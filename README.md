# lxd-installer

Offline installer script for **LXD** and its dependencies using locally stored Snap packages.

---

## Overview

**lxd-installer** is a lightweight Bash script designed by **Iman Homayouni** to install the LXD environment completely **offline** using pre-fetched Snap image files.  
It is optimized for air‑gapped Ubuntu environments where network access to the Snap store is restricted.

The script ensures correct environment detection, permission validation, and safe installation of consistent versions of `core22`, `snapd`, and `lxd`.

---

## Supported Operating Systems

| Distribution Codename | Ubuntu Version | Status |
|-----------------------:|:---------------|:-------|
| focal                 | 20.04 LTS      | ✅ Supported |
| jammy                 | 22.04 LTS      | ✅ Supported |
| noble                 | 24.04 LTS      | ✅ Supported |

Any other distributions are **not supported** and the script will exit automatically.

---

## Files and Structure

| File | Description |
|------|-------------|
| `lxd-installer.sh` | Main installer script |
| `/tmp/header.txt` | Version manifest printed on run |
| `/tmp/snap-files/` | Temporary working directory for Snap downloads |
| `/opt/lxd-installer/` | Required working path |

---

## Snap Packages Used

| Package | Version | Revision | Origin URL |
|----------|----------|-----------|-------------|
| core22   | 20250923 | 2139 | `http://storage.homayouni.info/snap-images/core22_2139.assert` |
| core22   | 20250923 | 2139 | `http://storage.homayouni.info/snap-images/core22_2139.snap` |
| snapd    | 2.72 | 25577 | `http://storage.homayouni.info/snap-images/snapd_25577.assert` |
| snapd    | 2.72 | 25577 | `http://storage.homayouni.info/snap-images/snapd_25577.snap` |
| lxd      | 5.21.4‑7b6bd68 | 36153 | `http://storage.homayouni.info/snap-images/lxd_36153.assert` |
| lxd      | 5.21.4‑7b6bd68 | 36153 | `http://storage.homayouni.info/snap-images/lxd_36153.snap` |

---

## Security Notes

- Must be executed **as root**.  
- Installation halts automatically if:
  - The OS is not `focal`, `jammy`, or `noble`.
  - User is not root.
- Recommended to verify Snap integrity with `sha256sum` before installation (optional enhancement).

---

## Usage

```bash
cd /opt/
git clone https://gitlab.homayouni.info/homayouni/lxd-installer
cd lxd-installer
bash lxd-installer.sh
```

The script will automatically:
- Check permissions and OS version.
- Display target Snap versions.
- Download and install LXD fully offline.

---

## License

The Hand Project is licensed under the GNU General Public License v3.0 (GPL‑3.0).

You are free to use, modify, and distribute this software, provided that:
- All redistributions must include the same license and attribution.
- Any derivative work must be released under GPL‑3.0 as well.
- There is no warranty; this software is provided “as is”.

For full license terms, see: [https://www.gnu.org/licenses/gpl-3.0.txt](https://www.gnu.org/licenses/gpl-3.0.txt)

---

## Author Notes
This script is part of the **Homayouni.info Infrastructure Toolkit**, a collection of deployment and observability automation utilities designed for reliability and minimal user intervention.

---

## Credits
- **Developed and maintained** – *Iman Homayouni*  
- **Documentation** – *ChatGPT (OpenAI)*  
© 2025 Homayouni.info

