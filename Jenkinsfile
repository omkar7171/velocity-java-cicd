pipeline {
    agent any
    environment {
        WORKSPACE = "/var/lib/jenkins/workspace/velocity-java-cicd"
    }

    stages {
        stage('Main Trigger') {
            steps {
                echo "Main trigger..."
                sh '''
                    cd $WORKSPACE
                    cat cicd/main-trigger.txt | sh
                '''
            }
        }

        stage('Compilation') {
            steps {
                echo "Compiling Java project..."
                sh '''
                    cd $WORKSPACE
                    cat cicd/compilation.txt | sh
                '''
            }
        }

        stage('Test') {
            steps {
                echo "Running tests..."
                sh 'cd $WORKSPACE && mvn clean test'
            }
        }

        stage('Build WAR') {
            steps {
                echo "Building WAR..."
                sh 'cd $WORKSPACE && mvn clean package'
            }
        }

        stage('Copy WAR') {
            steps {
                echo "Copying WAR to Docker context..."
                sh '''
                    cd $WORKSPACE
                    mkdir -p /var/lib/jenkins/docker
                    cp target/*.war /var/lib/jenkins/docker/
                    cat cicd/copy-wars.txt | sh
                '''
            }
        }

        stage('Deploy DEV (Docker)') {
            steps {
                echo "Deploying DEV container..."
                sh '''
                    cd $WORKSPACE
                    cat cicd/docker-deploy-dev.txt | sh
                '''
            }
        }

        stage('Deploy QA (Docker)') {
            steps {
                echo "Deploying QA container..."
                sh '''
                    cd $WORKSPACE
                    cat cicd/docker-deploy-qa.txt | sh
                '''
            }
        }

        stage('Shutdown') {
            when {
                branch 'master'
            }
            steps {
                echo "Shutdown step..."
                sh '''
                    cd $WORKSPACE
                    cat cicd/shutdown.txt | sh
                '''
            }
        }
    }

    post {
        success { echo "Pipeline succeeded." }
        failure { echo "Pipeline failed." }
        always  { echo "Cleanup or notifications here." }
    }
}
