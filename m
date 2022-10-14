From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages.nix: remove `inherit (*xorg) *`'s
Date: Fri, 14 Oct 2022 06:50:44 +0000
Message-ID: <195874.r1141902659@nixpkgs.nixlore.dev>
In-Reply-To: <195874@nixpkgs.nixlore.dev>
References: <195874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195874#pullrequestreview-1141902659
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. I appreciate this PR, since it reduces the definitions top-level/app-packages.nix and the package signature directly reflect the first level of pkgs.

Reviewed-by: ck3d <ck3d@users.noreply.github.com>
