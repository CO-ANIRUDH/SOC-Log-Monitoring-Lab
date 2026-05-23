# SOC Monitoring Workflow

## Overview

This project simulates a SOC (Security Operations Center) monitoring workflow using Splunk SIEM and Windows Security Logs.

---

## Workflow

```text
Attack Simulation
        ↓
Windows Security Logs
        ↓
Splunk Universal Forwarder
        ↓
Splunk Enterprise
        ↓
Detection Queries
        ↓
Dashboards
        ↓
Incident Investigation
```

---

## Components

### Windows Security Logs

Windows generates authentication and security-related logs.

Important Event IDs monitored:

| Event ID | Description |
|-----------|-------------|
| 4624 | Successful Login |
| 4625 | Failed Login |
| 4634 | Logoff |
| 4672 | Special Privileges Assigned |

---

### Universal Forwarder

Splunk Universal Forwarder collects Windows Security logs and forwards them to Splunk Enterprise.

---

### Splunk Enterprise

Splunk acts as the SIEM platform used for:

- Log collection
- Event analysis
- Threat detection
- Dashboard visualization
- Incident investigation

---

### Attack Simulation

Repeated failed login attempts were generated to simulate brute-force authentication attacks.

---

### Detection Logic

Splunk queries were used to identify suspicious authentication patterns.

Example brute-force detection query:

```spl
source="WinEventLog:Security" EventCode=4625
| bucket span=5m _time
| stats count by Account_Name,_time
| where count > 5
```

---

## Outcome

- Successfully centralized Windows Security logs into Splunk
- Simulated suspicious authentication activity
- Investigated failed login events
- Created SOC-style dashboards for monitoring