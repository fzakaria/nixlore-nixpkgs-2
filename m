From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Signal Desktop faulty version potentially causing data loss
Date: Fri, 08 Jan 2021 14:36:02 +0000
Message-ID: <108772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108772
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Just lost on two different NixOS machine my Signal Desktop history because of this faulty update...
I don't know, probably doesn't make sense for people to downgrade who are already upgraded but for others it dataloss

https://github.com/signalapp/Signal-Desktop/issues/4513

**To Reproduce**

Steps to reproduce the behavior:
1. Upgrade Signal Desktop
2. Restart Signal Desktop
3. Asks you to delete db, if you interact in a wrong way it will delete your data


**Notify maintainers**

@primeos (@ixmatus and @equirosa)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108772
