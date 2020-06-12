From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: don't use optimizations on Darwin
Date: Fri, 12 Jun 2020 10:31:58 +0000
Message-ID: <90174.c643200908@nixpkgs.nixlore.dev>
In-Reply-To: <90174@nixpkgs.nixlore.dev>
References: <90174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90174#issuecomment-643200908
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just asked on nix-darwin if anyone could run
```
$ nix build -f https://github.com/FRidh/nixpkgs/archive/opt-darwin.tar.gz python python3 
```
