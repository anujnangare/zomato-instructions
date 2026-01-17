echo "Creating keyrings directory..."
sudo mkdir -p /etc/apt/keyrings

# -----------------------------
# Install Java (Temurin 17)
# -----------------------------
echo "Adding Adoptium GPG key..."
curl -fsSL https://packages.adoptium.net/artifactory/api/gpg/key/public \
| sudo gpg --dearmor -o /etc/apt/keyrings/adoptium.gpg

echo "Adding Adoptium repository..."
echo "deb [signed-by=/etc/apt/keyrings/adoptium.gpg] \
https://packages.adoptium.net/artifactory/deb \
$(lsb_release -cs) main" \
| sudo tee /etc/apt/sources.list.d/adoptium.list > /dev/null

sudo apt update -y
sudo apt install -y temurin-17-jdk

echo "Java version:"
java -version

# -----------------------------
# Install Jenkins
# -----------------------------
echo "Adding Jenkins GPG key..."
sudo mkdir -p /usr/share/keyrings

curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
| sudo gpg --dearmor -o /usr/share/keyrings/jenkins-keyring.gpg

echo "Adding Jenkins repository..."
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.gpg] \
https://pkg.jenkins.io/debian-stable binary/" \
| sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update -y
sudo apt install -y jenkins

echo "Starting Jenkins..."
sudo systemctl enable jenkins
sudo systemctl start jenkins

echo "Jenkins status:"
sudo systemctl is-active jenkins

echo "Jenkins installed successfully."
echo "Initial Admin Password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword
