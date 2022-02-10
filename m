From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget2nix: init at unstable-2022-02-08
Date: Thu, 10 Feb 2022 03:31:04 +0000
Message-ID: <158739.c1034456445@nixpkgs.nixlore.dev>
In-Reply-To: <158739@nixpkgs.nixlore.dev>
References: <158739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158739#issuecomment-1034456445
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, a Bash version already exists at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/roslyn/create-deps.sh.

The upsides to mine over this are that it's done in parallel (which is nice for larger projects).
