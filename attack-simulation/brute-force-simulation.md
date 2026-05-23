# Brute Force Attack Simulation

## Objective

The objective of this simulation was to generate failed authentication events in Windows Security Logs and investigate them using Splunk SIEM.

---

## Attack Simulation Steps

1. Locked the Windows system using:

```text
Win + L
```

2. Entered incorrect passwords multiple times to simulate unauthorized login attempts.

Example passwords used:

```text
wrong123
admin123
password123
hello123
```

3. Repeated failed login attempts 10–20 times.

4. Logged into the system successfully afterward.

---

## Events Generated

| Event ID | Description |
|-----------|-------------|
| 4625 | Failed Login Attempt |
| 4624 | Successful Login |

---

## Detection Queries

### Failed Login Events

```spl
source="WinEventLog:Security" EventCode=4625
```

### Brute Force Detection

```spl
source="WinEventLog:Security" EventCode=4625
| bucket span=5m _time
| stats count by Account_Name,_time
| where count > 5
```

---

## Findings

- Multiple failed authentication events were generated successfully.
- Splunk detected repeated login failures.
- Authentication activity was centralized into the SIEM environment.
- The generated pattern resembled brute-force login behavior.

---

## Screenshots

- eventid4625.png
- failed-login-dashboard.png
- bruteforce-table.png