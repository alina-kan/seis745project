############################################
# INITIALIZE LAB PARAMETERS AND VARIABLES  #
############################################
INFRA_DIR=/home/codespace/seis745-dle-labs/infra-ec2
source ${INFRA_DIR}/lab-params.sh

############################################
# COPY FILES, CONNECT TO EC2 INSTANCE      #
############################################
EC2_DNS=`aws ec2 describe-instances --filters "Name=tag:Name,Values=${LAB_EC2_NAME}" "Name=instance-state-name,Values=running" --query 'Reservations[*].Instances[*].PublicDnsName | [0] | [0]' --output text`

ssh -i "${LAB_KEY_FILE}" "ec2-user@${EC2_DNS}"

############################################
# LAB COMMANDS ON EMR                      #
############################################
# Update system packages
sudo yum update
sudo yum install awscli

# Configure AWS CLI
aws configure
# Enter your AWS access key, secret key, region, and preferred output format

# Install Python and pip
sudo yum install python3
sudo yum install python3-pip

# Verify pip installation
pip3 --version

# Install Kaggle API
pip3 install kaggle

# Set up Kaggle credentials
mkdir ~/.kaggle
nano ~/.kaggle/kaggle.json

############################################
#{
#    "username": "alinkan429",
#    "key": "KGAT_0e46577d3b31a3b12450942635e77068"
#}
############################################

chmod 600 ~/.kaggle/kaggle.json

# Download the dataset
cd ~
kaggle datasets download -d hhs/health-insurance-marketplace

# Unzip the downloaded file
unzip health-insurance-marketplace.zip

# Upload to S3
aws s3 cp data s3://lab-ec2-base/data --recursive