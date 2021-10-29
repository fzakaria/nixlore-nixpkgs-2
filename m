From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "makeRustPlatform: allow to easily override stdenv"
Date: Fri, 29 Oct 2021 07:32:46 +0000
Message-ID: <143580.c954498711@nixpkgs.nixlore.dev>
In-Reply-To: <143580@nixpkgs.nixlore.dev>
References: <143580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143580#issuecomment-954498711
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we need to special case cross builds or use buildPackages.stdenv?
