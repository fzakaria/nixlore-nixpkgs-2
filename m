From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg 2.3.x update broke smartcard (Yubikey) support on Darwin
Date: Wed, 19 Jan 2022 16:06:41 +0000
Message-ID: <155629.c1016619585@nixpkgs.nixlore.dev>
In-Reply-To: <155629@nixpkgs.nixlore.dev>
References: <155629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155629#issuecomment-1016619585
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `gpg: error reading symlink '/proc/curproc/file': No such file or directory`

This one is a red herring, to be fixed in #155651
