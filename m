From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_how_to_install_Maplesoft_Maple_2019.0_on_Linux_by_any_way?= =?utf-8?q?=EF=BC=9F?=
Date: Wed, 09 Sep 2020 10:38:59 +0000
Message-ID: <97498.c689478302@nixpkgs.nixlore.dev>
In-Reply-To: <97498@nixpkgs.nixlore.dev>
References: <97498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97498#issuecomment-689478302
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably still download the installer here: https://de.maplesoft.com/download/index.aspx, then run `Maple2019.0LinuxX64Installer.run`. Note that this might not work on NixOS.
Supported Linux Systems for Maple 2019: https://www.maplesoft.com/support/install/2019/Maple/Install.html#MapleInstallGuide_Linux64SysReq

As the Installer is not freely redistributable or available for anonymous download, Maple will likely not be packaged in Nixpkgs. Sage is available as an alternative.
