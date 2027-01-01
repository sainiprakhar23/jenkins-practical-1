
pipeline {

    // 1. Run the pipeline on any available Jenkins agent
    agent any


    // 2. Configure GitHub webhook trigger
    triggers {
        githubPush()
    }

    options {
        // Disable Jenkins' automatic checkout.
        // We will explicitly checkout code in our Git Checkout stage.
        skipDefaultCheckout()
    }


    // 3. Define variables used throughout the pipeline
    environment {

        // Docker Hub username
        DOCKER_USER = 'sainiprakhar23'

        // Docker Hub repository name
        IMAGE_NAME = 'jenkins-static-site'

        // Use Jenkins build number as image version
        IMAGE_TAG = "${BUILD_NUMBER}"

        // Name of the container to be deployed
        CONTAINER_NAME = 'jenkins-practical1-one'

        // Host machine port
        HOST_PORT = '8085'
    }


    // 4. Define all pipeline stages
    stages {


        // STAGE 1: Retrieve source code from GitHub
        stage('Git Checkout') {

            steps {

                // Clone/checkout the repository configured in Jenkins SCM
                checkout scm

                echo 'GitHub repository connected successfully'
            }
        }


        // STAGE 2: Check Docker installation
        stage('Docker Version') {

            steps {

                // Execute Docker version command on Windows
                bat 'docker --version'
            }
        }

        // STAGE 5: Login and push image to Docker Hub

    stage('Docker Login') {

        steps {

            withCredentials([
                usernamePassword(
                    credentialsId: 'dockerhub-pat-practical1',
                    usernameVariable: 'DOCKER_USERNAME',
                    passwordVariable: 'DOCKER_PASSWORD'
                )
            ]) {

                bat '''
                    @echo off

                    REM Pass Jenkins credentials to PowerShell
                    REM Never print the actual token

                    powershell.exe -NoProfile -NonInteractive -ExecutionPolicy Bypass -Command "$u = ($env:DOCKER_USERNAME).Trim(); $p = ($env:DOCKER_PASSWORD).Trim(); Write-Output ('Username injected: ' + $u); Write-Output ('Token length: ' + $p.Length); if ($u -ne 'sainiprakhar23') { throw 'Incorrect Docker username' }; if ([string]::IsNullOrWhiteSpace($p)) { throw 'Docker token is empty' }; $p | docker login --username $u --password-stdin; if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }"

                    if errorlevel 1 exit /b 1
                '''
            }
        }
    }





        // STAGE 3: Build Docker image
        stage('Build Docker Image') {

            steps {

                // Build image using the Dockerfile in workspace
                // Format: docker-user/image-name:tag
                bat '''
                    docker build -t %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG% .
                '''
            }
        }


        // STAGE 4: Verify Docker image
        stage('Verify Image') {

            steps {

                // Check whether the newly built image exists
                bat '''
                    docker image inspect %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG%

                    docker images
                '''
            }
        }



        stage('Docker Push Image') {
            steps {
                bat '''
                    docker push %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG%
                '''
            }
        } 

        // STAGE 6: Deploy Docker container locally
        stage('Deploy Container') {

            steps {

                bat '''
                     docker stop %CONTAINER_NAME% 2>nul
                    docker rm %CONTAINER_NAME% 2>nul

                    docker run -d --name %CONTAINER_NAME% -p 8085:80 %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG%  

                '''
            }
        }


        // STAGE 7: Verify deployment
        stage('Verify Deployment') {

            steps {
                // Display the running container
                bat 'docker ps'
            }
        }

    }


    // 5. Actions after pipeline execution
    post {

        success {

            echo 'Jenkins automation completed successfully'
            echo 'Application URL: http://localhost:8085'
        }

        failure {

            echo 'Automation failed. Check Console Output.'
        }
    }
}





// pipeline{
//     agent any

//     options {
//         // Disable Jenkins' automatic checkout.
//         // We will explicitly checkout code in our Git Checkout stage.
//         skipDefaultCheckout()
//     }

//     // 2. Configure GitHub webhook trigger
//     triggers {
//         githubPush()
//     }



//     environment {
//         DOCKER_USER = "sainiprakhar23"
//         IMAGE_NAME  = "practical-1-jenkins"
//         IMAGE_TAG   = "${BUILD_NUMBER}"
//         CONTAINER_NAME = "practical-one"
//     }

//     stages{
//         stage('Git Check'){
//             steps{
//                 echo 'Github Connect Successfully'
//             }
//         }

//         stage('Docker Version'){
//             steps{
//                 bat 'docker --version'
//             }
//         }

//         stage('Build Docker Image'){
//             steps{
//                 bat '''
//                 docker build -t %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG% .
//                 '''
//             }
//         }

//         stage('Verify Image'){
//             steps{
//                 bat 'docker images'
//             }
//         }

//         stage('Docker Login'){
//             steps{
//                 withCredentials([
//                     usernamePassword(
//                         credentialsId: 'dockerhub-creds',
//                         usernameVariable: 'DOCKER_USERNAME',
//                         passwordVariable: 'DOCKER_PASSWORD'
//                     )
//                 ]){
//                     bat '''
//                     docker login -u "%DOCKER_USERNAME%" -p "%DOCKER_PASSWORD%"
//                     '''
//                 }
//             }
//         }

//         stage('Docker Push Image'){
//             steps{
//                 bat '''
//                 docker push %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG%
//                 '''
//             }
//         }

//         stage('Deploy Container'){
//             steps{
//                 bat '''
//                 docker stop %CONTAINER_NAME% 2>nul
//                 docker rm %CONTAINER_NAME% 2>nul

//                 docker run -d --name %CONTAINER_NAME% -p 8085:80 %DOCKER_USER%/%IMAGE_NAME%:%IMAGE_TAG%             
//                 '''
//             }
//         }

//         stage('verify Deployment'){
//             steps{
//                 bat 'docker ps'
//             }
//         }

//     }


//     post{
//         success{
//             echo'Jenkins Automated successfully'
//             echo'Application URL: http://localhost:8085'
//         }
//         failure{
//             echo 'Automation failed'
//         }
//     }
// }