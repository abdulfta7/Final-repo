pipeline {
    agent any

    tools {
        maven 'maven-3'
        jdk 'JDK-17'
    }

    environment {
        DOCKERHUB_REPO = 'abdulftah/hello-devops'
        SONAR_PROJECT_KEY = 'hello-devops'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                sh 'mvn -B clean verify'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                withSonarQubeEnv('SonarQube') {
                    sh "mvn -B sonar:sonar -Dsonar.projectKey=${SONAR_PROJECT_KEY}"
                }
            }
        }

        stage('Docker Build & Push') {
            steps {
                withCredentials([usernamePassword(credentialsId: 'dockerhub-creds', usernameVariable: 'DH_USER', passwordVariable: 'DH_PASS')]) {
                    sh '''
                        echo "$DH_PASS" | docker login -u "$DH_USER" --password-stdin
                        IMAGE_TAG="${DOCKERHUB_REPO}:${BUILD_NUMBER}"
                        docker build -t "$IMAGE_TAG" -t "${DOCKERHUB_REPO}:latest" .
                        docker push "$IMAGE_TAG"
                        docker push "${DOCKERHUB_REPO}:latest"
                    '''
                }
            }
        }
    }

    post {
        always {
            junit allowEmptyResults: true, testResults: 'target/surefire-reports/*.xml'
            archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
            sh 'docker logout || true'
        }
    }
}
