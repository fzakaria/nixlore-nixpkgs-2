From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 03 Dec 2021 22:40:48 +0000
Message-ID: <122420.c985890301@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-985890301
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update regarding `mapped-file` and `mapped-xattr`. It is my belief that I missed something when compiling my linux kernel. Today I had to figure something out and had to change up my kernel settings. These features seem to work fine. Sorry for the false alarm there.
