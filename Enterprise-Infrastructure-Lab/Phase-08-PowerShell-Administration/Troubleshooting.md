
# Phase 08 — Troubleshooting & Incident Analysis

## Incident 01 — VMware Virtual Disk Corruption

**Symptoms:** Domain controller failed to start following virtual disk corruption.

**Investigation:**
- Identified the active virtual disk through the VMX configuration.
- VMware disk consistency check confirmed corruption.
- Repaired the affected virtual disk using vmware-vdiskmanager.
- Rechecked disk consistency before starting the server.

**Verification:**
- Active Directory, DNS, and DHCP services operational.
- All 50 employee accounts preserved.
- Initial DNS diagnostic failure investigated through A, SRV, and CNAME record queries.
- Subsequent DNS diagnostic passed.
- Workstation connectivity, DNS resolution, and domain secure channel verified.

**Status:** Operational recovery verified. Underlying cause of recurring corruption remains unconfirmed.

## Incident 02 — Departmental Access Investigation

**Scenario:** Investigated potential employee access failure through the AGDLP permission model.

**Investigation:**
- Verified employee account status.
- Confirmed global security group membership.
- Validated domain local group nesting.
- Inspected SMB and NTFS permissions.
- Tested resource accessibility using a standard employee account.

**Results:**
- IT share: Access permitted.
- Finance share: Access denied.

**Status:** Intended access restrictions verified. No permission changes required.

## Incident 03 — Print Spooler Service Failure

**Ticket:** DT-PS-001

**Scenario:** Controlled reproduction of a stopped Print Spooler service.

**Resolution:**
- Identified stopped service using PowerShell.
- Started the Print Spooler service.
- Confirmed service status returned to Running.

**Status:** Service recovery verified. Physical printing was not tested.

## Incident 04 — Workstation Performance Assessment

**Ticket:** DT-PS-002

**Investigation:**
- Retrieved available physical memory.
- Identified the five processes with the highest memory consumption.
- Checked processor utilization.

**Results:**
- Memory utilization: Approximately 55.4%.
- CPU utilization: 5%.
- No significant CPU or memory pressure observed during sampling.

**Status:** Initial assessment completed. Sustained utilization and disk performance were not evaluated.

## Incident 05 — Recurring Cryptographic Services Failure

**Symptoms:** Cryptographic Services repeatedly terminated unexpectedly on DT-WS01.

| Diagnostic | Finding |
|---|---|
| System Event 7034 | Repeated unexpected service termination |
| Service exit code | 1067 |
| Service recovery | Started successfully but stopped within 30 seconds |
| Application Event 1005 | System catalog file access failure |
| Application Event 1000 | CryptSvc process crash |
| Exception code | 0xc0000006 |
| CHKDSK /scan | No filesystem problems detected |
| SFC /verifyonly | System file integrity violations |
| DISM /ScanHealth | Error 4448 — WOF resource table corruption |

**Assessment:** Evidence suggests Windows system file corruption may contribute to the recurring service failure. The underlying cause and relationship to previous storage incidents remain unconfirmed.

**Recommended next actions:**
1. Confirm a usable virtual machine backup.
2. Review CBS and DISM diagnostic logs.
3. Evaluate supported Windows component and system file repair methods.
4. Verify system integrity and sustained service stability following remediation.

**Status:** Open — remediation deferred to protect the existing lab environment.

## Troubleshooting Methodology

1. Gather information and determine scope.
2. Isolate the affected component.
3. Collect diagnostic evidence.
4. Apply the least disruptive justified resolution.
5. Verify technical and end-user functionality.
6. Document findings or escalate unresolved issues.
