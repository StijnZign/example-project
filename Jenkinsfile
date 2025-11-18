pipeline {
    agent none

    stages {
        stage('Build') {
            agent {
                dockerfile {
                    // Enable caching for incremental builds
                    args '-v /var/cache/jenkins:/root/.cache'
                }
            }
            stages {
                stage('Build example program') {
                    steps {
                        sh 'bazel build :all --remote_cache=http://192.168.2.4:9090'
                    }
                }
                stage('Build protobuf') {
                    steps {
                        sh 'bazel build @protobuf//:protobuf --remote_cache=http://192.168.2.4:9090'
                    }
                }
            }
        }
    }
}
