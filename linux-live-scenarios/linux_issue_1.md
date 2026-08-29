Linux Troubleshooting Guide: Server Not Reachable or Unable to Connect

This document outlines the step-by-step approach to troubleshooting a server that is unreachable or failing to connect, moving from network reachability down to application and firewall configuration.

---

## Step 1: Basic Network Reachability (Ping Check)
Verify whether the remote machine or server is powered on and responding to network requests.

* **Command:**
  ```bash
  ping -c 4 <Server_IP_Address>
  ```
* **How to Interpret:**
  * **Success:** Packets are received (`64 bytes from...`), indicating the network layer is healthy. Proceed to Step 2.
  * **Failure:** `Request timed out` or `Destination Host Unreachable` indicates the server is powered off, offline, or blocked by an overarching network partition.

---

## Step 2: Port & Service Availability Check
Check if the specific application port (e.g., Port 22 for SSH, Port 80 for HTTP) is actively listening and reachable.

* **Command:**
  ```bash
  nc -zv <Server_IP> 22
  ```
* **How to Interpret:**
  * **Success:** `succeeded!` or `open` means the network route and port are open.
  * **Failure:** `Connection refused` means the network is fine, but no application or service is listening on that specific port.

---

## Step 3: Local Service Status Check
Check whether the target system service (e.g., SSH, Nginx) is running locally on the server.

* **Command:**
  ```bash
  sudo systemctl status ssh
  ```
* **How to Interpret:**
  * **Active:** `Active: active (running)` indicates the service is up and healthy.
  * **Inactive/Failed:** `inactive (dead)` or `failed` confirms why a `Connection refused` error occurred.

---

## Step 4: Package Installation (If Service is Missing)
If the service unit cannot be found or is not installed, install or reinitialize the package.

* **Commands:**
  ```bash
  sudo apt update
  sudo apt install openssh-server -y
  ```
* **How to Interpret:**
  * Once installed, verify the service status again using Step 3 to ensure it starts automatically.

---

## Step 5: DNS Resolution Checks (If Hostname Fails)
If IP connection works but Hostname connections fail, troubleshoot domain resolution configuration files.

### **1. Check `/etc/hosts`**
* **Command:**
  ```bash
  cat /etc/hosts
  ```
* **What to check:** Ensure local IP-to-hostname mappings are accurate and loopback entries (`127.0.0.1 localhost`) are present.

### **2. Check `/etc/resolv.conf`**
* **Command:**
  ```bash
  cat /etc/resolv.conf
  ```
* **What to check:** Verify that valid `nameserver` IPs (such as `8.8.8.8`) are configured to resolve external domain names.

---

## Step 6: Network Route & Gateway Check
If both hostname and IP fail to connect, verify the default route configuration.

* **Command:**
  ```bash
  ip route
  ```
* **How to Interpret:**
  * Look for the **`default via <Gateway_IP>`** line. If missing, the server cannot communicate outside its local subnet. 
  * Test gateway reachability via: `ping -c 4 <Gateway_IP>`

---

## Step 7: Firewall & Security Policy Checks
If the server is up and network routes are clear, ensure local firewalls are not dropping traffic.

### **1. UFW (Uncomplicated Firewall - Ubuntu)**
* **Command:**
  ```bash
  sudo ufw status verbose
  ```
* **How to Interpret:** If active, ensure the required port is allowed (`sudo ufw allow 22/tcp`).

### **2. SELinux (RedHat/CentOS)**
* **Command:**
  ```bash
  sestatus
  ```
* **How to Interpret:** If set to `Enforcing`, strict security profiles might be blocking application communication.
