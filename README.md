# PC Utility Library

A toolbox of PowerShell scripts for Windows 10/11. Each script does one job. Destructive actions require confirmation.

## Structure

- `01-System-Diagnostics/` ... `10-Automation/` — 100 scripts grouped by category.
- `Core/` — shared logging, utilities, validation, backup, reporting.
- `Documentation/` — install, execution, safety, troubleshooting guides.
- `Tests/` — unit and integration tests.
- `windows/`, `mac/`, `linux/`, `common/` — earlier daily-use scripts.
- Every script has a matching `.bat` twin launcher.

## Scripts (1-100)

1. `01-System-Diagnostics/system-health-check.ps1` — checks overall Windows health (PowerShell)
2. `01-System-Diagnostics/system-information.ps1` — displays CPU, RAM, GPU, motherboard, BIOS, OS info (PowerShell)
3. `01-System-Diagnostics/hardware-diagnostics.ps1` — checks hardware status and device errors (PowerShell)
4. `01-System-Diagnostics/disk-health-check.ps1` — checks drive health via SMART (PowerShell)
5. `01-System-Diagnostics/battery-health-report.ps1` — generates laptop battery health report (PowerShell)
6. `01-System-Diagnostics/startup-audit.ps1` — lists programs set to launch at startup (PowerShell)
7. `01-System-Diagnostics/running-processes.ps1` — displays running processes, CPU and memory (PowerShell)
8. `01-System-Diagnostics/windows-event-analyzer.ps1` — identifies important errors in Event Logs (PowerShell)
9. `01-System-Diagnostics/driver-audit.ps1` — lists installed drivers and device problems (PowerShell)
10. `01-System-Diagnostics/system-resource-monitor.ps1` — monitors CPU, RAM, disk, network (PowerShell)
11. `02-Performance/temporary-file-cleaner.ps1` — removes eligible temporary files (PowerShell)
12. `02-Performance/windows-cache-cleaner.ps1` — clears selected Windows app caches (PowerShell)
13. `02-Performance/memory-usage-analyzer.ps1` — identifies RAM-heavy apps (PowerShell)
14. `02-Performance/high-cpu-process-finder.ps1` — finds high-CPU processes (PowerShell)
15. `02-Performance/disk-space-analyzer.ps1` — identifies large files and folders (PowerShell)
16. `02-Performance/startup-optimizer.ps1` — reviews and disables unnecessary startup apps (PowerShell)
17. `02-Performance/background-app-auditor.ps1` — reports background apps and resource usage (PowerShell)
18. `02-Performance/power-plan-manager.ps1` — displays and switches power plans (PowerShell)
19. `02-Performance/windows-animation-manager.ps1` — adjusts visual effects for performance (PowerShell)
20. `02-Performance/performance-report.ps1` — generates a performance report (PowerShell)
21. `03-Network/internet-connection-test.ps1` — tests connectivity to local and external destinations (PowerShell)
22. `03-Network/dns-cache-flusher.ps1` — flushes the DNS resolver cache (PowerShell)
23. `03-Network/dns-diagnostics.ps1` — tests DNS resolution and lookup failures (PowerShell)
24. `03-Network/network-adapter-reset.ps1` — restarts a selected network adapter (PowerShell)
25. `03-Network/ip-configuration-repair.ps1` — renews DHCP and repairs common IP issues (PowerShell)
26. `03-Network/wifi-profile-manager.ps1` — lists and manages saved Wi-Fi profiles (PowerShell)
27. `03-Network/network-speed-test.ps1` — measures internet download and upload speeds (PowerShell)
28. `03-Network/port-connection-checker.ps1` — checks whether remote ports are reachable (PowerShell)
29. `03-Network/network-usage-monitor.ps1` — reports network usage by interface (PowerShell)
30. `03-Network/network-diagnostic-report.ps1` — collects IP, DNS, gateway, adapter, connectivity info (PowerShell)
31. `04-Storage/large-file-finder.ps1` — finds files exceeding a specified size (PowerShell)
32. `04-Storage/duplicate-file-finder.ps1` — detects duplicate files using hashes (PowerShell)
33. `04-Storage/empty-folder-finder.ps1` — identifies empty directories (PowerShell)
34. `04-Storage/downloads-organizer.ps1` — organizes Downloads into file-type folders (PowerShell)
35. `04-Storage/recycle-bin-manager.ps1` — inspects and optionally empties Recycle Bin (PowerShell)
36. `04-Storage/disk-cleanup-assistant.ps1` — identifies safe storage cleanup opportunities (PowerShell)
37. `04-Storage/folder-size-analyzer.ps1` — calculates folder sizes and hotspots (PowerShell)
38. `04-Storage/file-extension-analyzer.ps1` — reports file types and storage usage (PowerShell)
39. `04-Storage/bulk-file-renamer.ps1` — renames multiple files using rules (PowerShell)
40. `04-Storage/file-integrity-checker.ps1` — calculates and compares file hashes (PowerShell)
41. `05-Windows-Repair/system-file-repair.ps1` — runs System File Checker (SFC) (PowerShell)
42. `05-Windows-Repair/windows-image-repair.ps1` — runs DISM image health checks and repair (PowerShell)
43. `05-Windows-Repair/windows-update-repair.ps1` — diagnoses Windows Update problems (PowerShell)
44. `05-Windows-Repair/windows-update-cache-reset.ps1` — resets Windows Update cache with safeguards (PowerShell)
45. `05-Windows-Repair/windows-service-diagnostics.ps1` — checks important Windows services (PowerShell)
46. `05-Windows-Repair/audio-troubleshooter.ps1` — diagnoses audio service and device problems (PowerShell)
47. `05-Windows-Repair/printer-troubleshooter.ps1` — checks printer services, queues, printing issues (PowerShell)
48. `05-Windows-Repair/bluetooth-troubleshooter.ps1` — diagnoses Bluetooth adapter and service problems (PowerShell)
49. `05-Windows-Repair/windows-activation-check.ps1` — checks Windows activation status (PowerShell)
50. `05-Windows-Repair/restore-point-manager.ps1` — creates and lists restore points (PowerShell)
51. `06-Security-Privacy/windows-defender-status.ps1` — checks Defender protection status (PowerShell)
52. `06-Security-Privacy/quick-malware-scan.ps1` — starts a Defender quick scan (PowerShell)
53. `06-Security-Privacy/full-malware-scan.ps1` — starts a full Defender scan (PowerShell)
54. `06-Security-Privacy/firewall-audit.ps1` — reviews Firewall profiles and rules (PowerShell)
55. `06-Security-Privacy/installed-software-audit.ps1` — lists installed apps and versions (PowerShell)
56. `06-Security-Privacy/suspicious-startup-audit.ps1` — reviews unusual startup entries (PowerShell)
57. `06-Security-Privacy/local-account-audit.ps1` — reports local accounts and status (PowerShell)
58. `06-Security-Privacy/password-policy-check.ps1` — reports local password policy (PowerShell)
59. `06-Security-Privacy/privacy-settings-audit.ps1` — reports selected privacy settings (PowerShell)
60. `06-Security-Privacy/security-posture-report.ps1` — generates a security overview (PowerShell)
61. `07-Software-Management/software-inventory.ps1` — generates installed-software inventory (PowerShell)
62. `07-Software-Management/winget-package-updater.ps1` — installs app updates via WinGet (PowerShell)
63. `07-Software-Management/application-uninstaller.ps1` — helps uninstall applications (PowerShell)
64. `07-Software-Management/broken-shortcut-finder.ps1` — finds shortcuts with missing targets (PowerShell)
65. `07-Software-Management/default-app-manager.ps1` — inspects default app associations (PowerShell)
66. `07-Software-Management/app-crash-analyzer.ps1` — extracts app crash info from event logs (PowerShell)
67. `07-Software-Management/environment-variable-manager.ps1` — views and manages env vars (PowerShell)
68. `07-Software-Management/winget-software-installer.ps1` — installs apps via WinGet (PowerShell)
69. `07-Software-Management/application-cache-cleaner.ps1` — cleans supported app caches (PowerShell)
70. `07-Software-Management/software-version-checker.ps1` — checks installed software versions (PowerShell)
71. `08-Backup-Recovery/personal-files-backup.ps1` — backs up selected user folders (PowerShell)
72. `08-Backup-Recovery/documents-backup.ps1` — backs up Documents, Desktop, Pictures (PowerShell)
73. `08-Backup-Recovery/browser-data-backup.ps1` — backs up browser bookmarks and data (PowerShell)
74. `08-Backup-Recovery/driver-backup.ps1` — exports third-party drivers (PowerShell)
75. `08-Backup-Recovery/backup-verifier.ps1` — verifies backup integrity using hashes (PowerShell)
76. `08-Backup-Recovery/scheduled-backup-setup.ps1` — creates scheduled backup tasks (PowerShell)
77. `08-Backup-Recovery/folder-synchronizer.ps1` — synchronizes folders with rules (PowerShell)
78. `08-Backup-Recovery/restore-file-assistant.ps1` — helps locate and restore files (PowerShell)
79. `08-Backup-Recovery/system-restore-check.ps1` — checks restore-point availability (PowerShell)
80. `08-Backup-Recovery/backup-cleanup-manager.ps1` — identifies outdated backups (PowerShell)
81. `09-Developer-Tools/git-environment-check.ps1` — checks Git install, config, version (PowerShell)
82. `09-Developer-Tools/python-environment-check.ps1` — checks Python installs and PATH (PowerShell)
83. `09-Developer-Tools/node-environment-check.ps1` — checks Node, npm, package managers (PowerShell)
84. `09-Developer-Tools/port-process-mapper.ps1` — maps listening ports to processes (PowerShell)
85. `09-Developer-Tools/developer-cache-cleaner.ps1` — finds package-manager and build caches (PowerShell)
86. `09-Developer-Tools/environment-path-auditor.ps1` — checks PATH for invalid or duplicate entries (PowerShell)
87. `09-Developer-Tools/local-server-manager.ps1` — lists and manages local dev services (PowerShell)
88. `09-Developer-Tools/docker-health-check.ps1` — checks Docker availability and containers (PowerShell)
89. `09-Developer-Tools/ssh-key-auditor.ps1` — lists SSH keys and checks permissions (PowerShell)
90. `09-Developer-Tools/development-environment-report.ps1` — generates dev machine report (PowerShell)
91. `10-Automation/daily-pc-maintenance.ps1` — runs non-destructive maintenance checks (PowerShell)
92. `10-Automation/shutdown-timer.ps1` — schedules shutdown with cancellation (PowerShell)
93. `10-Automation/restart-manager.ps1` — schedules or initiates a restart (PowerShell)
94. `10-Automation/folder-watchdog.ps1` — monitors folders for file changes (PowerShell)
95. `10-Automation/clipboard-manager.ps1` — inspects and manages clipboard text (PowerShell)
96. `10-Automation/wifi-qr-generator.ps1` — generates a QR code for a Wi-Fi network (PowerShell)
97. `10-Automation/file-search-utility.ps1` — searches files by name, extension, size, date (PowerShell)
98. `10-Automation/scheduled-task-manager.ps1` — lists, creates, manages scheduled tasks (PowerShell)
99. `10-Automation/pc-maintenance-dashboard.ps1` — presents system status and actions (PowerShell)
100. `10-Automation/one-click-pc-diagnostic.ps1` — runs diagnostics and generates a report (PowerShell)

## Earlier scripts

101. `windows/show-info.ps1` — prints hostname, user, IPs (PowerShell)
102. `windows/clean-deleted.ps1` — wipes traces of deleted files (PowerShell)
103. `windows/clean-deleted.bat` — launcher for clean-deleted.ps1 (Batch)
104. `windows/find-ram-hogs.ps1` — lists RAM-heavy processes and stops safe ones (PowerShell)
105. `windows/find-ram-hogs.bat` — launcher for find-ram-hogs.ps1 (Batch)
106. `windows/clear-browser-cache.ps1` — clears browser caches (PowerShell)
107. `windows/flush-network.ps1` — flushes DNS and resets Winsock (PowerShell)
108. `windows/restart-process.ps1` — stops and restarts a process (PowerShell)
109. `windows/disk-space.ps1` — shows free space per drive (PowerShell)
110. `windows/backup-folder.ps1` — zips a folder with date stamp (PowerShell)
111. `windows/toggle-theme.ps1` — toggles dark/light mode (PowerShell)
112. `windows/clear-print-queue.ps1` — clears printer queues (PowerShell)
113. `mac/clean-packages.sh` — cleans Homebrew (Bash)
114. `linux/clean-packages.sh` — cleans apt (Bash)
115. `common/hello.sh` — prints greeting with date/time (Bash)
116. `common/find-large-files.sh` — lists files over a size (Bash)
117. `common/kill-port.sh` — kills processes on a port (Bash)
118. `common/rename-files.sh` — renames files to lowercase with dashes (Bash)
119. `common/git-cleanup.sh` — deletes merged branches (Bash)
120. `common/top-processes.sh` — shows top CPU/RAM processes (Bash)
121. `common/backup-dir.sh` — backs up a directory to tar.gz (Bash)
122. `common/ping-check.sh` — checks internet connectivity (Bash)
123. `common/convert-images.sh` — converts images to a target format (Bash)
124. `common/count-loc.sh` — counts lines of code (Bash)
125. `02-Performance/free-ram-now.ps1` — frees RAM by stopping non-essential services and chosen processes (PowerShell)
126. `02-Performance/free-ram-now.bat` — launcher for free-ram-now.ps1 (Batch)
127+. `*.bat` twins for the above (Batch)

## Standards

- Safety: no destructive action without confirmation.
- Logging: record actions, errors, timestamps.
- Error handling: proper exceptions and messages.
- Compatibility: declare supported Windows versions.
- Permissions: request admin only when needed.
- Backups: back up configs before modifying.
- Reversibility: provide rollback where possible.
- Validation: validate paths, inputs, parameters.
- Documentation: explain purpose, usage, requirements, limits.

## Donations

Buy coffee for the developer.

Solana address: `C3ngXXSvSCtpYP7giRAV3w9rTfCg1F2aPk3LhBTa7H9A`

## License

MIT (see LICENSE).