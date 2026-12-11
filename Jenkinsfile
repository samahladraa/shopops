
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

        stage('Build Docker Images') {
            steps {
                bat '''
                    echo Building UI...
                    "%DOCKER_CLI_EXE%" build -t 680674375749.dkr.ecr.us-east-1.amazonaws.com/shopops/ui:latest -f src\\ui\\Dockerfile src\\ui
                    if errorlevel 1 exit /b 1

                    echo Building Catalog...
                    "%DOCKER_CLI_EXE%" build -t 680674375749.dkr.ecr.us-east-1.amazonaws.com/shopops/catalog:latest -f src\\catalog\\Dockerfile src\\catalog
                    if errorlevel 1 exit /b 1

                    echo Building Carts...
                    "%DOCKER_CLI_EXE%" build -t 680674375749.dkr.ecr.us-east-1.amazonaws.com/shopops/carts:latest -f src\\cart\\Dockerfile src\\cart
                    if errorlevel 1 exit /b 1

                    echo Building Orders...
                    "%DOCKER_CLI_EXE%" build -t 680674375749.dkr.ecr.us-east-1.amazonaws.com/shopops/orders:latest -f src\\orders\\Dockerfile src\\orders
                    if errorlevel 1 exit /b 1

                    echo Building Checkout...
                    "%DOCKER_CLI_EXE%" build -t 680674375749.dkr.ecr.us-east-1.amazonaws.com/shopops/checkout:latest -f src\\checkout\\Dockerfile src\\checkout
                    if errorlevel 1 exit /b 1

                    echo All five Docker images built successfully.
                '''
            }
        }
    }

    post {
        success {
            echo 'ShopOps environment verification and Docker builds completed successfully.'
        }
        failure {
            echo 'ShopOps pipeline failed. Check the console output.'
        }
    }
}
