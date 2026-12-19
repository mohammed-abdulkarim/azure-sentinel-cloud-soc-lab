🛡️ Azure Sentinel Cloud SOC & SIEM Lab

An end-to-end Cloud Security Operations Center (SOC) and Security Information and Event Management (SIEM) lab built from scratch using Microsoft Azure, Microsoft Sentinel, Sysmon, and Azure Logic Apps.

🏗️ Architecture Overview

Show Code
Download diagram SVG

🚀 Project Phases & Implementation


Phase 1: Network Infrastructure & Perimeter Security

• Created a dedicated Resource Group (rg-soc-lab) and isolated Virtual Network (vnet-soc-lab).
• Configured a Network Security Group (Lab-NSG) enforcing least-privilege firewall rules, restricting administrative SSH (Port 22) and RDP (Port 3389) access exclusively to my personal IP address.

Phase 2: Virtual Machine Deployment

• Provisioned both Windows Server 2022 (vm-windows-lab) and Ubuntu Linux (vm-ubuntu-soc) virtual machines inside the isolated VNET.
• Verified secure remote connectivity via RDP and SSH.

Phase 3: Endpoint Telemetry with Sysmon

• Installed Microsoft Sysmon (System Monitor) on the Windows Server endpoint to capture granular process creation, network connections, and security events beyond default OS logging.

Phase 4: SIEM Onboarding & Log Ingestion

• Deployed a centralized Log Analytics Workspace (law-soc-lab) and enabled Microsoft Sentinel.
• Configured the Windows Security Events via AMA data connector and created a Data Collection Rule (dcr-windows-sysmon) to stream endpoint telemetry into Sentinel in real time.

Phase 5: Threat Detection (KQL) & Automated Response (SOAR)

• Scheduled Analytics Rule: Engineered a custom KQL detection rule (Failed Windows Login Detected) scanning every 5 minutes for unauthorized login attempts:kusto
SecurityEvent
| where EventID == 4625
Use code with caution.
• Automated Playbook: Built an Azure Logic Apps workflow (Send-Alert-Email) triggered on incident creation to automatically send real-time email alerts.
• Live Validation: Simulated failed login attempts on the Windows Server VM, confirmed live incident creation in Microsoft Sentinel, and verified automated email delivery.

🛠️ Technologies Used

• Cloud Platform: Microsoft Azure (Virtual Networks, NSGs, Virtual Machines, Azure Policy)
• SIEM & Log Management: Microsoft Sentinel, Azure Log Analytics Workspace, Azure Monitor Agent (AMA)
• Endpoint Monitoring: Microsoft Sysmon (Sysinternals)
• Query Language & Automation: Kusto Query Language (KQL), Azure Logic Apps (SOAR)
