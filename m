From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hub: Add test, git reference
Date: Sun, 03 Jan 2021 17:50:18 +0000
Message-ID: <107887.c753652694@nixpkgs.nixlore.dev>
In-Reply-To: <107887@nixpkgs.nixlore.dev>
References: <107887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107887#issuecomment-753652694
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's mainly because @ofborg runs these tests for us if they are in `passthru.tests`. And locally I can use `nix-update <PKG> --test` to do the same.
