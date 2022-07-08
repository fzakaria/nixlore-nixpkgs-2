From: "prolic" <prolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cdparanoia fails to cross-build
Date: Fri, 08 Jul 2022 18:52:57 +0000
Message-ID: <180188.c1179275560@nixpkgs.nixlore.dev>
In-Reply-To: <180188@nixpkgs.nixlore.dev>
References: <180188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180188#issuecomment-1179275560
X-GitHub-Login: prolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. I could build cdparanoia from nixpkgs master, however I run into further problems. First vulkan-loader (I patched from nixpkgs master and it works) and then kmod (build fails also on nixpkgs master branch). Closing this one and creating a new ticket regarding kmod. Thanks all.
