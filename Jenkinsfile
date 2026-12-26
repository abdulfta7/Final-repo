pipeline {
    agent any

    tools {
        maven 'maven-3'  
        jdk 'JDK-17'    
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                sh 'mvn clean package'
            }
        }

        stage('Run App') {
            steps {
                sh 'java -jar target/hello-devops-1.0-SNAPSHOT.jar'
            }
        }
    }

    post {
        always {
            
            junit allowEmptyResults: true, testResults: 'target/surefire-reports/*.xml'
            archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
        }
    }
}
