# Control mapping verification

Reviewed on 2026-11-29 for Group 8A. The project records Jai Dey as the reviewer; official-source checking and this record were prepared with ChatGPT assistance at his request.

All eight rule entries in `mappings/controls.json` were checked. Their seven unique ATT&CK IDs and eight unique NIST IDs exist and match their displayed names. No ID replacements were needed. The `verified` flag means identifier and name accuracy was checked. It does not certify that a finding establishes an ATT&CK technique or that the application implements a complete NIST control.

## ATT&CK identifiers

The [official version history](https://attack.mitre.org/resources/versions/) identifies Enterprise ATT&CK v20.1 as current on the review date. Technique-specific version numbers are separate from the catalog version.

| ID | Verified name | Official source |
|---|---|---|
| T1039 | Data from Network Shared Drive | [MITRE](https://attack.mitre.org/techniques/T1039/) |
| T1213 | Data from Information Repositories | [MITRE](https://attack.mitre.org/techniques/T1213/) |
| T1078 | Valid Accounts | [MITRE](https://attack.mitre.org/techniques/T1078/) |
| T1052.001 | Exfiltration Over Physical Medium: Exfiltration over USB | [MITRE](https://attack.mitre.org/techniques/T1052/001/) |
| T1567.002 | Exfiltration Over Web Service: Exfiltration to Cloud Storage | [MITRE](https://attack.mitre.org/techniques/T1567/002/) |
| T1074 | Data Staged | [MITRE](https://attack.mitre.org/techniques/T1074/) |
| T1091 | Replication Through Removable Media | [MITRE](https://attack.mitre.org/techniques/T1091/) |

## NIST identifiers

Names were checked in NIST's [Revision 5 control catalog PDF](https://csrc.nist.gov/CSRC/media/Projects/risk-management/800-53%20Downloads/800-53r5/SP_800-53_v5_1-derived-OSCAL.pdf). The printed page numbers below differ from PDF viewer page numbers. The [publication page](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final) and [Release 5.2.0 change summary](https://csrc.nist.gov/files/projects/Risk-Management/800-53%20Comment%20Site/SP800-53-r5.2.0-changes.pdf) were also checked; none of the eight entries below is listed as changed in that release.

| ID | Verified name | Printed page |
|---|---|---|
| AU-6 | Audit Record Review, Analysis, and Reporting | 56 |
| AC-6 | Least Privilege | 21 |
| AC-2(12) | Account Management: Account Monitoring for Atypical Usage | 5 |
| AC-3 | Access Enforcement | 6 |
| MP-7 | Media Use | 164 |
| SC-7(10) | Boundary Protection: Prevent Exfiltration | 290 |
| PM-12 | Insider Threat Program | 197 |
| SI-3 | Malicious Code Protection | 325 |

The mapping uses the enhancement name alone for AC-2(12), and includes the parent name for SC-7(10). Both identify the intended control enhancement. NIST's hierarchy separator is rendered as a colon in the JSON.

## Rule relevance and qualifications

These are project-specific interpretations from comparing `RULES` in `src/ueba/detection.py` with the official descriptions. They are not mappings endorsed by MITRE or NIST.

| Rule | ATT&CK interpretation and evidence still needed | Related NIST controls |
|---|---|---|
| MASS_DOWNLOAD | T1039 applies to network-share collection and T1213 to repository collection. A transfer-volume alert alone does not establish the source or malicious collection. | AU-6 supports audit analysis; AC-6 informs privilege review. |
| AFTER_HOURS | T1078 is an account-abuse hypothesis. Unusual hours do not establish credential compromise or abuse. | AC-2(12) concerns atypical account use; AU-6 concerns audit analysis. |
| CROSS_DEPT_SENSITIVE | T1213 is contextual when the accessed files are in an information repository. Cross-department access is not automatically unauthorized. | AC-6 and AC-3 guide review of privileges and access authorization. |
| NEW_DEVICE_TRANSFER | T1052.001 requires evidence of USB transfer; T1567.002 requires a cloud-storage destination. A new-device alert establishes neither channel on its own. | MP-7 applies to media use; SC-7(10) is a related preventive control. |
| SUSTAINED_INCREASE | T1074 is a weak investigative hypothesis, not an observed staging event. Increased 14-day transfer volume does not show a staging directory or centralized collection. | AU-6 supports analysis; PM-12 provides organizational handling context. |
| NEW_USB_USER | T1052.001 is a possible follow-up investigation. Connecting a USB device does not establish file copying or exfiltration. | MP-7 concerns media restrictions; AU-6 supports review. |
| OTHER_USER_PC | T1078 is an account-abuse hypothesis. Using another user's assigned computer does not establish use of that person's credentials. | AC-2(12) supports atypical-use review; AC-6 guides privilege review. |
| EXECUTABLE_TO_USB | T1091 is an investigative lead. An executable copied to USB is not proof of malware, execution or replication to another system. | MP-7 concerns media use; SI-3 concerns malicious-code protection. |

The existing IDs remain as contextual investigative references. No detector, risk score, approval rule or mapping lookup behavior was changed by this review.
