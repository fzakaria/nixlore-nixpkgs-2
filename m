From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/impure.nix: fix overlay directory check
Date: Fri, 01 Sep 2023 16:18:45 +0000
Message-ID: <249165.c1703002147@nixpkgs.nixlore.dev>
In-Reply-To: <249165@nixpkgs.nixlore.dev>
References: <249165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249165#issuecomment-1703002147
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to have a `lib.filesystem.isDirectory` as described in https://github.com/NixOS/nixpkgs/pull/224834#issuecomment-1497793328
