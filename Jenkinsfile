// Q5: Jenkins pipeline for running the automated tests
// Needs on the agent: Python 3, Google Chrome, and for the mobile suite: Appium 2 + Android emulator/device.
// Jenkins plugins: Pipeline, Git, Robot Framework, JUnit.
// Note: a declarative pipeline allows only ONE `stages` block, so the 3 stages from the template are placed inside it.
pipeline {
    agent { label 'automation' }   // or: agent any

    parameters {
        choice(name: 'SUITE', choices: ['all', 'web', 'api', 'mobile', 'python'], description: 'Which tests to run')
        string(name: 'APPIUM_URL', defaultValue: 'http://127.0.0.1:4723', description: 'Appium server URL (mobile suite)')
    }

    environment {
        RESULTS_DIR = 'results'
        REQRES_API_KEY = credentials('reqres-api-key')   // Jenkins "Secret text" credential; remove if not needed
    }

    options {
        timestamps()
        timeout(time: 60, unit: 'MINUTES')
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                checkout scm
                // or: git branch: 'main', url: 'https://github.com/<your-user>/ttb-automation-assignment.git'
            }
        }

        stage('Run Test Automate') {
            steps {
                sh '''
                    python3 -m venv .venv
                    . .venv/bin/activate
                    pip install -r requirements.txt
                    rm -rf ${RESULTS_DIR} && mkdir -p ${RESULTS_DIR}
                '''
                script {
                    def runRobot = { String name, String path, String extra = '' ->
                        // returnStatus: keep going when tests fail, so every suite runs and results are still published
                        sh(returnStatus: true, script: """
                            . .venv/bin/activate
                            robot --outputdir ${RESULTS_DIR}/${name} --output output.xml --xunit xunit.xml \
                                  --variable HEADLESS:True ${extra} ${path}
                        """)
                    }
                    if (params.SUITE in ['all', 'python']) {
                        sh(returnStatus: true, script: '''
                            . .venv/bin/activate
                            python -m pytest 01_duplicate_items 06_simple_cipher --junitxml=${RESULTS_DIR}/python/pytest.xml
                        ''')
                    }
                    if (params.SUITE in ['all', 'web']) {
                        runRobot('web', '02_web_login')
                    }
                    if (params.SUITE in ['all', 'api']) {
                        runRobot('api', '03_api_reqres', "--variable REQRES_API_KEY:\${REQRES_API_KEY}")
                    }
                    if (params.SUITE in ['all', 'mobile']) {
                        runRobot('mobile', '04_mobile_minimal_todo/tests', "--variable APPIUM_URL:${params.APPIUM_URL}")
                    }
                }
            }
        }

        stage('Send Result To Jenkins') {
            steps {
                // Robot Framework plugin: report.html / log.html + pass rate trend on the job page
                robot(outputPath: "${RESULTS_DIR}",
                      outputFileName: '**/output.xml',
                      reportFileName: '**/report.html',
                      logFileName: '**/log.html',
                      passThreshold: 100.0,
                      unstableThreshold: 80.0,
                      otherFiles: '**/*.png')
                junit(allowEmptyResults: true, testResults: "${RESULTS_DIR}/**/*.xml")
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: "${RESULTS_DIR}/**", allowEmptyArchive: true
        }
    }
}
