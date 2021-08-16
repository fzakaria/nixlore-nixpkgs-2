From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: fix musl build
Date: Mon, 16 Aug 2021 10:44:27 +0000
Message-ID: <134293.c899410631@nixpkgs.nixlore.dev>
In-Reply-To: <134293@nixpkgs.nixlore.dev>
References: <134293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134293#issuecomment-899410631
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build lowdown pkgsMusl.lowdown pkgsStatic.lowdown pkgsCross.musl64.lowdown nix nixStatic
