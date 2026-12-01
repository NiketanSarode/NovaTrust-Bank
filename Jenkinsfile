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

        stage('Verify Database') {
            steps {
                sh '''
                    set -e

                    echo "Waiting for MySQL to become ready..."

                    for i in $(seq 1 30); do
                        if docker exec novatrust-db \
                            mysqladmin ping -h 127.0.0.1 --silent; then
                            echo "MySQL is ready!"
                            exit 0
                        fi

                        sleep 5
                    done

                    echo "MySQL did not become ready."
                    docker logs --tail 50 novatrust-db
                    exit 1
                '''
            }
        }

        stage('Verify Application') {
            steps {
                sh '''
                    set -e

                    docker compose ps

                    curl --fail --silent --show-error \
                    --retry 12 \
                    --retry-delay 5 \
                    --retry-connrefused \
                    http://127.0.0.1:8080/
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
            echo 'NovaTrust deployment successful!'
        }

        failure {
            echo 'Deployment failed. Check Console Output.'
        }
    }
}
