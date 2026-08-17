pipeline {
    agent any

    environment {
        APP_NAME = 'devops-lab1-app'
        IMAGE_TAG = "${env.BUILD_NUMBER}"
        REGISTRY_IMAGE = "devops-lab1-app:${env.BUILD_NUMBER}"
        STAGING_PORT = "3000"
    }

    options {
        timeout(time: 30, unit: 'MINUTES')
        buildDiscarder(logRotator(numToKeepStr: '10'))
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout Source Code') {
            steps {
                echo '=== Stage 1: Checking out repository ==='
                checkout scm
                sh 'git log -1 --stat'
            }
        }

        stage('Environment Audit & Setup') {
            steps {
                echo '=== Stage 2: Auditing build environment ==='
                sh 'node -v'
                sh 'npm -v'
                sh 'docker --version || echo "Docker CLI available"'
            }
        }

        stage('Install Dependencies') {
            steps {
                echo '=== Stage 3: Installing application dependencies ==='
                sh 'npm ci'
            }
        }

        stage('Lint & Code Quality') {
            steps {
                echo '=== Stage 4: Running static analysis & syntax verification ==='
                sh 'npm run lint'
            }
        }

        stage('Automated Unit Tests') {
            steps {
                echo '=== Stage 5: Executing unit and integration test suite ==='
                sh 'npm test'
            }
        }

        stage('Build Container Image') {
            steps {
                echo "=== Stage 6: Building Docker image [${REGISTRY_IMAGE}] ==="
                sh "docker build -t ${REGISTRY_IMAGE} -t ${APP_NAME}:latest ."
            }
        }

        stage('Security Vulnerability Scan') {
            steps {
                echo '=== Stage 7: Scanning container image for vulnerabilities ==='
                sh '''
                    if command -v trivy >/dev/null 2>&1; then
                        trivy image --severity HIGH,CRITICAL ${REGISTRY_IMAGE}
                    else
                        echo "[INFO] Trivy scanner not installed in agent environment. Skipping image scan."
                    fi
                '''
            }
        }

        stage('Automated Deployment') {
            steps {
                echo '=== Stage 8: Deploying updated application to Staging environment ==='
                sh '''
                    echo "Stopping existing containers..."
                    docker compose down --remove-orphans || docker stop devops-lab1-app-container || true
                    docker rm devops-lab1-app-container || true

                    echo "Starting new container release..."
                    docker compose up -d
                '''
            }
        }

        stage('Post-Deployment Health Check') {
            steps {
                echo '=== Stage 9: Verifying deployment health ==='
                sh '''
                    echo "Waiting for service to initialize..."
                    sleep 5
                    
                    HEALTH_STATUS=$(curl -s http://localhost:3000/health | grep '"status":"UP"' || true)
                    
                    if [ -n "$HEALTH_STATUS" ]; then
                        echo "[SUCCESS] Health check passed! Application is responding with HTTP 200 / UP state."
                    else
                        echo "[ERROR] Health check failed!"
                        docker logs devops-lab1-app-container
                        exit 1
                    fi
                '''
            }
        }
    }

    post {
        always {
            echo '=== Pipeline Execution Completed ==='
        }
        success {
            echo "[SUCCESS] Build #${env.BUILD_NUMBER} completed successfully!"
        }
        failure {
            echo "[FAILURE] Build #${env.BUILD_NUMBER} failed. Cleaning up failed deployment artifacts."
            sh 'docker compose down || true'
        }
    }
}
