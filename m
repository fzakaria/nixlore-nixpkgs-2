From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit clobbers python311 PYTHONPATH entries with references to python310 packages
Date: Wed, 10 May 2023 17:00:44 +0000
Message-ID: <223275.c1542532701@nixpkgs.nixlore.dev>
In-Reply-To: <223275@nixpkgs.nixlore.dev>
References: <223275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223275#issuecomment-1542532701
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this needs to be done 

https://github.com/NixOS/nixpkgs/blob/fc7d9a1281aaefdcca113d91fd18cbc30f4d5e84/pkgs/tools/package-management/poetry/default.nix#L49-L53
