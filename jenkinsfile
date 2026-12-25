pipeline {
    agent any

    tools {
        maven 'Maven-3'   // لازم الاسم ده يطابق الاسم اللي هتعرفه في Jenkins
        jdk 'JDK-17'      // لازم الاسم ده يطابق الاسم اللي هتعرفه في Jenkins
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
            // بيحفظ ملف الـ JAR وتقارير التست بعد كل Build
            junit allowEmptyResults: true, testResults: 'target/surefire-reports/*.xml'
            archiveArtifacts artifacts: 'target/*.jar', fingerprint: true
        }
    }
}
