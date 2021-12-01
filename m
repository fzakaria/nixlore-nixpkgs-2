From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware is really big
Date: Wed, 01 Dec 2021 21:45:51 +0000
Message-ID: <148197.c984082462@nixpkgs.nixlore.dev>
In-Reply-To: <148197@nixpkgs.nixlore.dev>
References: <148197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148197#issuecomment-984082462
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder how often there's a new subdir...

And uh, what about files at the root? Looks like [they use `other` there](https://git.alpinelinux.org/aports/tree/main/linux-firmware/APKBUILD?id=87f6509d7aee77e5c5f5b2753690e039be33d359#n82).
