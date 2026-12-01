pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {

        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Validate Files') {
            steps {
                sh '''
                    set -e

                    test -f Dockerfile
                    test -f docker-compose.yml
                    test -f database/novatrust_schema.sql

                    docker --version
                    docker compose version
                '''
            }
        }

        stage('Build and Deploy') {
            steps {
                withCredentials([
                    string(
                        credentialsId: 'novatrust-db-password',
                        variable: 'DB_PASSWORD'
                    ),
                    string(
                        credentialsId: 'novatrust-mysql-root-password',
                        variable: 'MYSQL_ROOT_PASSWORD'
                    )
                ]) {
                    sh '''
                        set +x
                        set -e
                        umask 077

                        printf 'DB_PASSWORD=%s\\nMYSQL_ROOT_PASSWORD=%s\\n' \
                        "$DB_PASSWORD" "$MYSQL_ROOT_PASSWORD" > .env

                        docker compose config -q

                        docker compose up -d --build
                    '''
                }
            }
        }

        stage('Initialize Database') {
            steps {
                withCredentials([
                    string(
                        credentialsId: 'novatrust-mysql-root-password',
                        variable: 'MYSQL_ROOT_PASSWORD'
                    )
                ]) {
                    sh '''
                        set +x
                        set -e

                        echo "Waiting for MySQL..."

                        for i in $(seq 1 30); do
                            if docker exec novatrust-db \
                                mysqladmin ping -h 127.0.0.1 --silent; then
                                echo "MySQL is ready!"
                                break
                            fi

                            if [ "$i" -eq 30 ]; then
                                echo "MySQL did not become ready."
                                docker logs --tail 50 novatrust-db
                                exit 1
                            fi

                            sleep 5
                        done

                        TABLE_COUNT=$(docker exec \
                            -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" \
                            novatrust-db \
                            mysql -uroot -Nse \
                            "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='novatrustbank';")

                        echo "Existing tables: $TABLE_COUNT"

                        if [ "$TABLE_COUNT" -eq 0 ]; then
                            echo "Database is empty. Importing schema..."

                            docker exec -i \
                                -e MYSQL_PWD="$MYSQL_ROOT_PASSWORD" \
                                novatrust-db \
                                mysql -uroot novatrustbank \
                                < database/novatrust_schema.sql

                            echo "Database schema imported successfully!"
                        else
                            echo "Tables already exist. Skipping schema import."
                        fi
                    '''
                }
            }
        }

        stage('Verify Application') {
    steps {
        sh '''
            set -e

            echo "Waiting for NovaTrust Bank application..."

            for attempt in $(seq 1 30); do

                if curl -fsS \
                    --connect-timeout 3 \
                    --max-time 10 \
                    http://127.0.0.1:8080/ \
                    -o /tmp/novatrust-homepage.html; then

                    echo "Application is responding successfully!"
                    echo "Homepage verification passed."
                    exit 0
                fi

                echo "Attempt ${attempt}/30 failed."
                echo "Waiting 5 seconds before retry..."
                sleep 5
            done

            echo "Application did not become ready in time."

            sudo docker logs --tail 80 novatrust-app || true

            exit 1
        '''
    }
}
    }

    post {
        always {
            sh '''
                rm -f .env
            '''
        }

        success {
            echo 'NovaTrust CI/CD deployment successful!'
        }

        failure {
            echo 'Deployment failed. Check Console Output.'
        }
    }
}
