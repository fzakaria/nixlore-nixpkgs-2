From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.1.0 -> 7.2.0
Date: Sat, 17 Dec 2022 19:04:57 +0000
Message-ID: <206163.c1356391212@nixpkgs.nixlore.dev>
In-Reply-To: <206163@nixpkgs.nixlore.dev>
References: <206163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206163#issuecomment-1356391212
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain about this.  It's not just about Hydra.nixos.org.  I'd rather this worked for anyone trying to use nixpkgs qemu, without needing to patch and recompile their kernel (a rather intrusive thing).  Though I admit that i686 is a rather low-interest platform nowadays.
