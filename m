From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Wed, 23 Nov 2022 13:48:25 +0000
Message-ID: <172736.r1191682004@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#pullrequestreview-1191682004
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This reimplements a lot more of nix-shell in bash than I would like. I wonder if it wouldn't be possible to factor nix-shell to support this use-case better.
Even so, I agree that this is ready to merge as it is, and can be changed later if anyone wants to do it.

Reviewed-by: yorickvP <yorickvP@users.noreply.github.com>
