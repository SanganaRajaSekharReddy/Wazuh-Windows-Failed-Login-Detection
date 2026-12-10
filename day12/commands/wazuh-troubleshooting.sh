#!/usr/bin/env bash
# Read-only checks on the authorized Ubuntu Wazuh server.
sudo systemctl status wazuh-manager wazuh-indexer wazuh-dashboard --no-pager
sudo pgrep -a wazuh-db
sudo /var/ossec/bin/agent_control -l
sudo grep -ai 'wazuh-db' /var/ossec/logs/ossec.log | tail -20
sudo grep -a '"eventID":"4625"' /var/ossec/logs/alerts/alerts.json | tail -5
sudo grep -a '"id":"60204"' /var/ossec/logs/alerts/alerts.json | tail -3
curl -k -I --max-time 15 https://localhost
# Recovery commands used manually after diagnosis:
# sudo systemctl restart wazuh-manager
# sudo systemctl start wazuh-indexer
# -k is for the local lab certificate only.
