From: "SebastienWae" <SebastienWae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build
Date: Mon, 28 Mar 2022 07:21:59 +0000
Message-ID: <166035.c1080289371@nixpkgs.nixlore.dev>
In-Reply-To: <166035@nixpkgs.nixlore.dev>
References: <166035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166035#issuecomment-1080289371
X-GitHub-Login: SebastienWae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry but I no longer have a machine that uses that driver, but it looks like it's broken with linux 5.17.
Here is the patch used by Arch: https://github.com/archlinux/svntogit-community/blob/packages/broadcom-wl-dkms/trunk/012-linux517.patch
