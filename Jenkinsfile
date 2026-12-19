pipeline {
    agent any 

    options {
    skipDefaultCheckout(true)
}

    parameters {
        choice(
            name: 'ENVIRONMENT', 
            choices: ['dev', 'staging', 'prod'], 
            description: 'Select the target environment'
        )
    }
        stages {
            stage ('git checkout') {
                steps{
                    checkout scm
                }
            }

            stage ('Display execution user, working directory and Terraform version'){
                steps{
                    sh 'whoami'
                    sh 'pwd'
                    sh 'terraform version'
                }
            }

            stage ('Check formatting recursively without modifying files'){
                steps {
                    sh 'terraform fmt -check -recursive' 
                }
            }

            stage ('Initialize Dev configuration without backend'){
                steps {
                    dir('environments/dev') {
                        sh 'terraform init -backend=false'
                    }
                }
            }
                stage ('Validate the Dev root module') {
                    steps {
                        dir('environments/dev') {
                            sh 'terraform validate'
                        }
                    }
                }
            }
        }
    
