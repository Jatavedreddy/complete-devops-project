pipeline {
    agent any
    
    // 1. Define Parameters (User Inputs)
    parameters {
        string(name: 'VERSION', defaultValue: '1.0.0', description: 'App Version')
        choice(name: 'ENVIRONMENT', choices: ['dev', 'test', 'staging'], description: 'Deploy Target')
    }

    stages {
        // 2. Build Stage
        stage('Build') {
            steps {
                echo "Building Version ${params.VERSION} for ${params.ENVIRONMENT}"
                // Give permission inside Jenkins container
                sh 'chmod +x scripts/build.sh' 
                sh './scripts/build.sh'
            }
        }

        // 3. Test Stage (Parallel!)
        stage('Test') {
            parallel {
                stage('Unit Tests') {
                    steps {
                        echo "Running Unit Tests..."
                        // Re-running the test logic to show parallel capability
                        sh 'java -cp src/main/java:src/test/java com.devops.CalculatorTest'
                    }
                }
                stage('Integration Tests') {
                    steps {
                        echo "Simulating Integration Tests..."
                        sleep 2 // Fake delay
                        echo "Integration tests passed"
                    }
                }
            }
        }

        // 4. Package Stage
        stage('Package') {
            steps {
                echo "Packaging Artifacts..."
                // Create a version file
                sh "echo Version: ${params.VERSION} > version.txt"
                sh "echo Env: ${params.ENVIRONMENT} >> version.txt"
            }
        }

        // 5. Deploy Stage (Conditional)
        stage('Deploy') {
            // Only deploy if the environment is NOT 'test'
            when {
                expression { params.ENVIRONMENT != 'test' }
            }
            steps {
                echo "Deploying to ${params.ENVIRONMENT}..."
                sleep 2
                echo "Deployment Complete!"
            }
        }
    }

    // 6. Post-Build Actions
    post {
        always {
            archiveArtifacts artifacts: 'calculator.jar, version.txt', fingerprint: true
        }
        success {
            echo "Pipeline Succeeded!"
        }
        failure {
            echo "Pipeline Failed!"
        }
    }
}
