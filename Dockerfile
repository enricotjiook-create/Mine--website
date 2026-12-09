steps:
  - name: 'gcr.io/google.com/cloudsdktool/cloud-sdk'
    id: 'PRECHECK'
    entrypoint: 'bash'
    args:
      - '-c'
      - |
        set -euo pipefail
        gcloud artifacts repositories describe mijnwebsite \
          --location=europe-west1 \
          --project="${PROJECT_ID}"

  - name: 'gcr.io/cloud-builders/docker'
    id: 'BUILD'
    args:
      - 'build'
      - '--file=Dockerfile'
      - '--tag'
      - 'europe-west1-docker.pkg.dev/${PROJECT_ID}/mijnwebsite/gododus-website:${SHORT_SHA}'
      - '.'

  - name: 'gcr.io/cloud-builders/docker'
    id: 'PUSH'
    args:
      - 'push'
      - 'europe-west1-docker.pkg.dev/${PROJECT_ID}/mijnwebsite/gododus-website:${SHORT_SHA}'

options:
  logging: CLOUD_LOGGING_ONLY

timeout: '600s'
