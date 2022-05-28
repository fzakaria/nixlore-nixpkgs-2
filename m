From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_390.147_=E2=86=92_390.151,_470.10?= =?utf-8?q?3.01_=E2=86=92_470.129.06,_510.68.02_=E2=86=92_515.48.07?=
Date: Sat, 28 May 2022 14:10:51 +0000
Message-ID: <173859.c1140272480@nixpkgs.nixlore.dev>
In-Reply-To: <173859@nixpkgs.nixlore.dev>
References: <173859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173859#issuecomment-1140272480
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removal of `pci_dma` compat and renaming of `acpi_bus_get_device` broke the driver on 5.18
