# Phase 09 — Troubleshooting & Incident Analysis

[Return to Phase 09](README.md)

## Support workflow

1. Gather the user's symptoms, recent changes, scope, and business impact.
2. Isolate the failing layer: network/DNS, authentication, mapping/policy, group membership, or resource permissions.
3. Verify the expected configuration and authorization before making changes.
4. Apply the smallest appropriate fix. Escalate changes outside the support role's authority.
5. Verify from the affected user's session; check authorized and unauthorized access.
6. Document symptoms, root cause, changes, outcome, and outstanding risks.

## 09.1 — Unplanned infrastructure recovery

**Symptoms:** DT-WS01 obtained an APIPA address (169.254.68.123), DHCP renewal timed out, domain DNS queries failed, TCP 445 failed and the workstation secure channel returned False.

**Investigation:** DT-DC01 services had been observed running, with an active DHCP scope, authorized server, valid interface binding and available addresses. The server was later observed shutting down. System event 1074 reported that the Windows evaluation license period had expired; event 6006 accompanied the shutdown. This was a genuine lab outage, not a deliberately introduced exercise. A temporary static-address diagnostic was inadvertently run on the domain controller rather than the workstation; the DC was subsequently restored to its intended address.

**Resolution:** Restored the evaluation server's licensing availability, restored the internal DC address to 192.168.50.10 and removed the temporary NAT adapter used for the activation attempt. On DT-WS01, restored DHCP-provided addressing and DNS and performed a release/renew and DNS cache flush. The renewed lease showed 192.168.50.100, DHCP and DNS both at 192.168.50.10. ICMP, DNS resolution and TCP 445 succeeded, yet secure channel verification remained False. Domain controller discovery using nltest succeeded, isolating the remaining issue to workstation domain trust rather than basic connectivity. Used Test-ComputerSecureChannel -Repair with authorized domain administrator credentials (entered securely; no credentials recorded).

**Verification:** Secure channel True on a separate follow-up test, SYSVOL and IT share accessible as the administrator. Subsequent standard-employee tests verified operational connectivity and access. The cause of the broken secure channel itself was not independently established; the licensing remediation was for the lab evaluation period, not permanent production licensing.

**Status:** Operational recovery verified. Previous Cryptographic Services/component-store corruption (Phase 08) was not remediated by this work.

## DT-FS-001 — User can read but cannot save to IT

**Scenario:** A controlled SMB permission change reduced DUCETECH\DL-IT-Share-Modify from Change to Read, while the underlying NTFS Modify permission remained unchanged.

**Investigation:** Verified the IT share ACL and NTFS ACL on C:\DuceTech\Shares\IT. As j.carter, directory listing succeeded but creating Permission-Test.txt returned Access Denied. This confirmed connectivity and read access while isolating the write restriction.

**Root cause:** SMB allowed Read only, so NTFS Modify could not make a network write succeed.

**Resolution:** Restored the existing domain-local group's SMB Change permission without modifying NTFS or granting broad access.

**Verification:** As j.carter, New-Item successfully created Permission-Test.txt after the permission restoration. Set-Content wrote "IT permissions successfully restored." to \\DT-DC01\IT\Permission-Test.txt and Get-Content returned the same text. A reboot was not required.

**Evidence:** [Read-only access denied](../Screenshots/94-SMB-ReadOnly-Access-Denied.png) and [write access restored](../Screenshots/95-SMB-Write-Access-Restored.png).

**Status:** Closed — simulated incident resolved.

## DT-FS-002 — Employee transfers from IT to Finance

**Scenario:** Approved lab employee transfer. The user's identity and existing profile were retained.

**Investigation:** Verified the account was enabled and originally in the IT OU and GG-IT-Users. Moving the AD object to the Finance OU left the old IT group membership unchanged.

**Resolution:** Removed GG-IT-Users and added GG-Finance-Users, preserving Domain Users. Finance access was granted through GG-Finance-Users → DL-Finance-Share-Modify. The existing Finance resource permissions were not loosened.

**Verification:** IT path returned Access Denied/False; Finance file write/read succeeded using James-Transfer-Test.txt with the text "Finance access verified." A subsequent policy result still listed old IT groups in the local logon token despite server-side membership and resource access being correct. A complete sign-out and fresh sign-in refreshed the local security token to GG-Finance-Users and DL-Finance-Share-Modify. The mapped Finance drive remained accessible.

**Evidence:** [Department transfer verification](../Screenshots/96-Department-Transfer-Verification.png).

**Status:** Closed — role transition and access verified.

## DT-FS-003 — Finance network drive provisioning

**Scenario:** Finance staff need a convenient F: drive instead of typing the UNC path each time.

**Implementation:** As j.carter, verified F: was free and mapped it manually to \\DT-DC01\Finance. The mapped drive and existing transfer test file were visible. Created GPO-Finance-Drive-Mapping and linked it to the Finance OU; configured User Configuration → Preferences → Windows Settings → Drive Maps with Finance label, F: and the UNC path. The initial configuration screenshot shows Update and Reconnect. Removal when no longer applied was configured and later functionally validated.

**Verification:** Removed the manually created mapping, confirmed no entries in net use, refreshed Group Policy, verified both Finance GPOs applied, and confirmed F: reappeared and the file could be read. This established automatic policy-driven mapping, not just persistence of the manual map.

**Status:** Completed.

## DT-FS-004 — Missing Finance mapped drive

**Scenario:** Disabled the drive-mapping GPO link in a controlled exercise.

**Investigation:** gpupdate succeeded, but gpresult /r /scope user showed GPO-Finance-Drive-Mapping as Disabled (Link) and GPO-Finance-ControlPanel-Restriction still applied. net use showed no mapped drives. Test-Path \\DT-DC01\Finance returned True. The direct path worked, ruling out a general connectivity failure or lack of access to the share.

**Root cause:** Disabled GPO link, not an unavailable file server or bad folder permissions.

**Resolution:** Re-enabled the GPO link and refreshed user policy.

**Verification:** Both Finance GPOs appeared under Applied Group Policy Objects, net use returned F: → \\DT-DC01\Finance, and Get-Content F:\James-Transfer-Test.txt returned "Finance access verified." No manual remapping or full restart was required.

**Status:** Closed — simulated incident resolved.

## DT-SEC-001 — Finance employee has excessive HR access

**Scenario:** A controlled excessive-permission assignment added j.carter to GG-HR-Users while retaining GG-Finance-Users.

**Baseline:** With only the Finance role, the Finance path was accessible and HR returned Access Denied.

**Investigation:** After the addition, Test-Path returned True for both Finance and HR. The local interactive group listing still showed Finance groups, so server-side AD membership was checked rather than assuming the local logon token was authoritative for server access. Server-side results showed the extra GG-HR-Users membership. That group was a member of DL-HR-Share-Modify, which had SMB Change and NTFS Modify on the HR share. The HR ACLs were correctly scoped to the resource group. No HR file content was opened or modified as part of the test.

**Root cause:** The wrong person had access, not that the resource was incorrectly configured.

**Resolution:** Removed only j.carter from GG-HR-Users, retained Finance group membership, and refreshed the user's logon session.

**Verification:** AD membership showed Domain Users and GG-Finance-Users only. The user's refreshed group listing showed Finance groups; Finance path was True, HR returned Access Denied/False, and the Finance transfer test file read successfully.

**Status:** Closed — least-privilege access restored. This was a controlled lab exercise, not an actual security breach.

## Decision guide

| Symptom | First useful check | Next layer to investigate |
|---|---|---|
| 169.254.x.x address, internal connection fails | ipconfig /all, DHCP renewal | DHCP service, scope, binding, virtual network |
| Server IP responds but name does not resolve | Resolve-DnsName | DNS client/server configuration |
| Domain discovery succeeds but secure channel is broken | nltest /dsgetdc and Test-ComputerSecureChannel | Workstation computer-account trust |
| Direct UNC works, mapped letter missing | net use, gpresult | Drive mapping preference, GPO link/scope, letter conflict |
| Read works but write fails | Share ACL and file/folder ACL | SMB vs. NTFS effective access |
| Unexpected user can access protected share | AD group membership and nested resource group | Incorrect identity entitlement vs. resource ACL |
| Group changed but local token still shows prior role | whoami /groups and server-side membership | Sign out/in, then verify resource access |

## Closure validation

Core AD DS, DNS, DHCP and Server services were running. The lab retained 50 employee accounts, five departmental global groups with 50 direct memberships in total, and five departmental network shares. DT-WS01 verified secure channel True, name resolution to 192.168.50.10, network connectivity True, TCP 445 True and SYSVOL access True. These checks establish the tested lab functionality, not complete system integrity.
