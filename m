From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 16 Aug 2020 15:54:18 +0000
Message-ID: <93654.c674543612@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-674543612
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfect! Both packages build, and the test pass with either `stateVersion = "20.09"` or `stateVersion = "20.03"`!

Do you still want to be writing something for the 20.09 release notes?

If you do, I think you need to add to the file `nixos/doc/manual/release-notes/rl-2009.xml`. If you don't, no worries, I don't mind writing to it either ^^
