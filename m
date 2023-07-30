From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Formally deprecate `boot.loader.raspberryPi`
Date: Sun, 30 Jul 2023 21:56:24 +0000
Message-ID: <241534.c1657275117@nixpkgs.nixlore.dev>
In-Reply-To: <241534@nixpkgs.nixlore.dev>
References: <241534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241534#issuecomment-1657275117
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I also have some questions. The NixOs Wiki doesn't recommend against the raspberry bootloader at all. See: https://nixos.wiki/wiki/NixOS_on_ARM/Raspberry_Pi . Much to the contrary, some documentation in that article seems to me to only work correctly when using that bootloader. My installation is also just a year old and I did not even know that I did something unsupported until today. Can you update the Wiki with an official recommendation or upgrade path and also add a link to the error message with information regarding this deprecation?
