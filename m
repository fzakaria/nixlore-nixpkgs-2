From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 29 Apr 2022 17:45:14 +0000
Message-ID: <161788.c1113567629@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1113567629
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nouveau` is not really a good choice i guess. i have a 1050 Ti and it works well with the proprietary driver, even for most games
but since i want to use open source software, i mainly use AMD GPUs

There are probably still a lot of UX issues that are unrelated to the installer. I try to fix them one after another... it's already way better than some years ago.

 Since NixOS is not perfect, the Installer also does not have to be perfect to be an improvement. So maybe we can merge it tomorrow.
