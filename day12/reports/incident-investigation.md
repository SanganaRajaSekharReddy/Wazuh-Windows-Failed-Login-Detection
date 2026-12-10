# Day 12 incident investigation
Date: 10 December 2026
Classification: Authorized local lab activity, not a confirmed compromise.

## Evidence
Four dashboard hits for rule 60122, level 5, Windows event 4625, agent 001.
Alert times (IST, rounded): 10:27:42, 10:28:23, 10:39:03, 10:40:11.
Target: SOC_Test_User (nonexistent); logon type 3; NTLM; status 0xC000006D; substatus 0xC0000064.
First two alerts used IPv4 loopback; last two used IPv6 link-local.

## Investigation
Repeated test calls returned authentication failures but Windows recorded fewer events than calls. Rule 60204 was not observed. Caching was suspected but not proven.
Manager database socket refused connections; restarting the manager restored the database process and active agent status.
Indexer startup timed out, causing dashboard HTTP 503. Starting the indexer restored dashboard login redirect (302) and Threat Hunting access.

## Disposition
Individual failed-login detection verified. Brute-force correlation pending. No evidence of successful unauthorized access in this test. In a real incident, review source, account, successful logins and related activity before escalation.
