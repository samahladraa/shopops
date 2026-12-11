
pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Verify Environment') {
            steps {
                bat '''
                    echo Checking Docker...
                    if not defined DOCKER_CLI_EXE exit /b 1
                    "%DOCKER_CLI_EXE%" version
                    if errorlevel 1 exit /b 1

                    echo Checking Git...
                    git --version
                    if errorlevel 1 exit /b 1

                    echo Checking AWS CLI...
                    if not defined AWS_CLI_EXE exit /b 1
                    "%AWS_CLI_EXE%" --version
                    if errorlevel 1 exit /b 1

                    echo Checking Kubernetes...
                    if not defined KUBECTL_EXE exit /b 1
                    "%KUBECTL_EXE%" version --client
                    if errorlevel 1 exit /b 1

                    echo Checking Helm...
                    if not defined HELM_EXE exit /b 1
                    "%HELM_EXE%" version --short
                    if errorlevel 1 exit /b 1
                '''
            }
        }

        stage('Verify ShopOps Files') {
            steps {
                bat '''
                    if not exist src\\app\\chart\\shopops-values.yaml exit /b 1
                    if not exist terraform\\environments\\dev\\eks\\main.tf exit /b 1
                    if not exist terraform\\modules\\eks\\main.tf exit /b 1

                    echo ShopOps project files verified.
                '''
            }
        }
    }

    post {
        success {
            echo 'ShopOps environment verification completed successfully.'
        }
        failure {
            echo 'ShopOps verification failed. Check the console output.'
        }
    }
}
