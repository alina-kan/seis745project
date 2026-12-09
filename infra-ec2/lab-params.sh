############################################
# INITIALIZE LAB PARAMS                    #
############################################
CLIENT_IP="69.180.155.120" # Change this line
LAB_EC2_NAME="lab-ec2-base"
LAB_KEY_NAME="${LAB_EC2_NAME}-keypair"
LAB_KEY_FILE="/workspaces/codespaces-blank/${LAB_KEY_NAME}.pem"
CODESPACE_IP=`curl ifconfig.me`