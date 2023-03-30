From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [calamares-installer] try to create new partition schema but is not possible to clean lvm partitions
Date: Thu, 30 Mar 2023 13:47:30 +0000
Message-ID: <223912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223912
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi NixOS Team,

I try to install NixOS 22.11 version.
In past i have QubesOS 4.1 with multiple lvm partition.
With try to create new partitions in NixOS calamares; but this is not created by calamares because all old partitions is not deleted.

I think is necessary to delete old lvm, vg, pv to install new NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223912
