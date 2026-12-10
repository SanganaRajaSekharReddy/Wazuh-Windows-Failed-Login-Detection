# Windows Failed Login Detection Using Wazuh

## Project Overview
This is my first hands-on SOC Analyst project. I used Wazuh SIEM to practise monitoring Windows security events and investigating failed login attempts.

## Objective
To understand how SOC Analysts monitor Windows authentication events and investigate suspicious login activity.

## Tools Used
- Wazuh SIEM
- Ubuntu Linux
- Windows
- Oracle VirtualBox

## Lab Architecture
- Ubuntu: Wazuh Manager
- Windows: Wazuh Agent
- Wazuh Dashboard: Security monitoring and investigation

## Practical Tasks
1. Installed and configured Wazuh Server.
2. Installed Wazuh Agent on Windows.
3. Connected Windows Agent to Wazuh Manager.
4. Verified that the agent was Active.
5. Practised searching for Windows failed login events.

## Important Windows Security Events

| Event ID | Description |
|---|---|
| 4624 | Successful login |
| 4625 | Failed login |

## Detection Query

```text
data.win.system.eventID:4625
```

## Learning Outcomes
- Understanding SIEM monitoring.
- Understanding Windows security events.
- Learning basic security event investigation.
- Understanding Wazuh Agent and Manager communication.

## Screenshots
Add screenshots of:
- Wazuh dashboard
- Active Windows Agent
- Threat Hunting search
- Event details (if matching events were found)

## Conclusion
This project helped me understand the basics of Windows security monitoring using Wazuh and gave me practical experience with a beginner SOC Analyst home lab.

**Project Status:** Practical lab completed.

## Day 12 — Authentication detection and SIEM recovery (10 December 2026)

Windows audit policy was verified for success and failure. Controlled local authentication tests used a nonexistent account. Wazuh Threat Hunting confirmed four level-5 alerts (rule 60122, event 4625).

| Finding | Result |
|---|---|
| Failed-login alerts | 4 |
| Authentication | NTLM, network logon type 3 |
| Source addresses | IPv4 loopback and IPv6 link-local |
| Failure substatus | 0xC0000064 (unknown user) |
| Wazuh database | Recovered after manager restart |
| Indexer | Recovered after service start |
| Dashboard | HTTP 503 resolved; HTTP 302 and dashboard verified |
| Brute-force correlation | Not triggered; insufficient matching events |

### Day 12 documentation
- [Incident investigation](day12/reports/incident-investigation.md)
- [Windows monitoring commands](day12/commands/windows-monitoring.ps1)
- [Wazuh troubleshooting commands](day12/commands/wazuh-troubleshooting.sh)
- [Rule analysis](day12/rules/rule-analysis.md)

Dashboard query: `rule.id:60122`. The installed rule 60204 maps to T1110 and uses eight matching events within 240 seconds from the same source IP. Individual alerts are verified; correlated detection is pending. All testing was authorized and local.

**Author:** Sangana Raja Sekhar Reddy
