# --- SCA / CONTAINER VULNERABILITIES ---
# Scanners will flag this because Python 2.7 on Debian Stretch is ancient 
# and contains hundreds of known critical vulnerabilities (CVEs).
FROM python:2.7-stretch

# --- IAC (INFRASTRUCTURE AS CODE) VULNERABILITIES ---
# Scanners will flag these as insecure infrastructure configurations.
# Bad practice 1: Explicitly running the container as the 'root' administrator
USER root
# Bad practice 2: Exposing port 22 (SSH), which is a massive security risk
EXPOSE 22

# --- SECRETS VULNERABILITIES ---
# Scanners will immediately catch these exposed AWS credentials.
ENV AWS_ACCESS_KEY_ID="AKIAIOSFODNN7EXAMPLE"
ENV AWS_SECRET_ACCESS_KEY="wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"
ENV DATABASE_PASSWORD="SuperSecretPassword123!"

# A simple command to make the Dockerfile valid
RUN echo "Testing Cortex AppSec SCA, IaC, and Secrets..."

# END
