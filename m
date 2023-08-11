From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: stop using types.string
Date: Fri, 11 Aug 2023 19:51:56 +0000
Message-ID: <247937.c1675292524@nixpkgs.nixlore.dev>
In-Reply-To: <247937@nixpkgs.nixlore.dev>
References: <247937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247937#issuecomment-1675292524
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just use `nix-channel --rollback`, I believe. Repeat until the errors go away.
