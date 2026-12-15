
pipeline {
    agent any

    environment {
        IMAGE_NAME = 'website-responsive-cicd-nginx'
        CONTAINER_NAME = 'website-container'
    }

    stages {
        stage('Checkout') {
            steps {
                echo 'Source code checked out from GitHub'
            }
        }

        stage('Verify Docker') {
            steps {
                sh 'docker --version'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .'
            }
        }

        stage('Deploy using Ansible') {
            steps {
                sh '''
                    ansible-playbook ansible/deploy.yml \
                    -e image_name=${IMAGE_NAME} \
                    -e image_tag=${BUILD_NUMBER}
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                sh 'curl -f http://localhost/'
            }
        }
    }

    post {
        success {
            echo 'CI/CD pipeline completed successfully!'
        }
        failure {
            echo 'CI/CD pipeline failed. Check the console output.'
        }
    }
}
