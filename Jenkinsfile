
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
                    docker version

                    echo Checking Git...
                    git --version

                    echo Checking AWS CLI...
                    "C:\\Users\\Timossilo\\AppData\\Local\\Programs\\Amazon\\AWSCLIV2\\aws.exe" --version

                    echo Checking Kubernetes...
                    "C:\\Users\\Timossilo\\AppData\\Local\\Programs\\DockerDesktop\\resources\\bin\\kubectl.exe" version --client

                    echo Checking Helm...
                    "C:\\Users\\Timossilo\\AppData\\Local\\Microsoft\\WinGet\\Packages\\Helm.Helm_Microsoft.Winget.Source_8wekyb3d8bbwe\\windows-amd64\\helm.exe" version --short
                '''
            }
        }

        stage('Verify ShopOps Files') {
            steps {
                bat '''
                    if not exist src\\app\\chart\\shopops-values.yaml exit /b 1
                    if not exist terraform\\environments\\dev\\eks exit /b 1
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
