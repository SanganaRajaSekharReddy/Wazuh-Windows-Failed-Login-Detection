# Wazuh detection rule analysis
| Rule | Level | Meaning | Result |
|---|---|---|---|
| 60122 | 5 | Unknown user or bad password | Four alerts verified |
| 60204 | 10 | Multiple Windows Logon Failures | Not triggered |
| 40111 | 10 | Multiple authentication failures | Inspected, not verified |

Installed rule 60204: authentication_failed group, same win.eventdata.ipAddress, MS_FREQ=8, timeframe=240 seconds, MITRE T1110.
Rule 40111: frequency 12, timeframe 160 seconds, same_source_ip, T1110.
Rule 60122 carried T1531 metadata in the observed alerts; this does not establish account access removal.
No default rules were modified. The lab did not establish that enough matching events reached the correlation engine.
