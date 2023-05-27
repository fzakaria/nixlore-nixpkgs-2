From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome SIGTRAP when a window is moved in the activities view
Date: Sat, 27 May 2023 11:30:37 +0000
Message-ID: <234408.c1565358157@nixpkgs.nixlore.dev>
In-Reply-To: <234408@nixpkgs.nixlore.dev>
References: <234408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234408#issuecomment-1565358157
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I use the following extensions:
- blur my shell
- custom hot corners - extended
- hide top bar
but these worked fine in previous revisions

This is X11 - have an nvidia GPU

Here's the output of `bt full`:
[gdb.txt](https://github.com/NixOS/nixpkgs/files/11581687/gdb.txt)
