From: "9p4" <9p4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: factorio: unable to run the campaign
Date: Wed, 01 Nov 2023 07:04:12 +0000
Message-ID: <91409.c1788508632@nixpkgs.nixlore.dev>
In-Reply-To: <91409@nixpkgs.nixlore.dev>
References: <91409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91409#issuecomment-1788508632
X-GitHub-Login: 9p4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did put together an inotify based bash script (and also a version in C) but it didn't activate fast enough before factorio errored out.
[factorio_chowner.c](https://github.com/NixOS/nixpkgs/files/13224295/factorio_chowner.c.txt)
