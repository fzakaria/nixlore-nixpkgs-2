From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Sun, 01 May 2022 18:44:28 +0000
Message-ID: <161788.c1114307088@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1114307088
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Did you boot the installer in UEFI mode?

yes, otherwise it would not have installed systemd-boot

it looks like this. it might just be how the Gigabyte/AMI BIOS works

![signal-2022-05-01-203926](https://user-images.githubusercontent.com/91113/166159839-74200411-f72d-43ed-8396-4cd497991883.jpeg)

so it would be good to know if others are able to boot UEFI installs as expected
