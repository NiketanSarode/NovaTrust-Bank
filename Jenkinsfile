```groovy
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
                sh '''
                    docker compose up -d --build
                '''
            }
        }

        stage('Verify Application') {
            steps {
                sh '''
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
        success {
            echo 'NovaTrust deployment successful!'
        }

        failure {
            echo 'Deployment failed. Check Console Output.'
        }
    }
}
```
