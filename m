From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: size-based: fix build with template-haskell 2.17
Date: Tue, 01 Mar 2022 12:24:55 +0000
Message-ID: <162351.c1055390400@nixpkgs.nixlore.dev>
In-Reply-To: <162351@nixpkgs.nixlore.dev>
References: <162351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162351#issuecomment-1055390400
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build haskellPackages.size-based

In the future, the correct commit message format would be `haskellPackages.size-based: fix build with template-haskell 2.17` instead of `haskellPackages: size-based: ...`.  There is a (very) small amount of tooling around Nixpkgs that knows to do special things with this format.
