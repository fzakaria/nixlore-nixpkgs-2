From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: rkvm: Virtual KVM switch for Linux machines
Date: Sun, 03 Jan 2021 06:53:30 +0000
Message-ID: <108276.c753577038@nixpkgs.nixlore.dev>
In-Reply-To: <108276@nixpkgs.nixlore.dev>
References: <108276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108276#issuecomment-753577038
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, debian's libevdev-dev pkg:

```
❯ tar xvf data.tar.xz 
./
./usr/
./usr/include/
./usr/include/libevdev-1.0/
./usr/include/libevdev-1.0/libevdev/
./usr/include/libevdev-1.0/libevdev/libevdev-uinput.h
./usr/include/libevdev-1.0/libevdev/libevdev.h
./usr/lib/
./usr/lib/x86_64-linux-gnu/
./usr/lib/x86_64-linux-gnu/libevdev.a
./usr/lib/x86_64-linux-gnu/pkgconfig/
./usr/lib/x86_64-linux-gnu/pkgconfig/libevdev.pc
./usr/share/
./usr/share/doc/
./usr/share/doc/libevdev-dev/
./usr/share/doc/libevdev-dev/changelog.Debian.gz
./usr/share/doc/libevdev-dev/copyright
./usr/share/man/
./usr/share/man/man3/
./usr/share/man/man3/libevdev.3.gz
./usr/lib/x86_64-linux-gnu/libevdev.so
```
