From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: remove designation as broken
Date: Sun, 31 Jul 2022 02:39:36 +0000
Message-ID: <183639.c1200335294@nixpkgs.nixlore.dev>
In-Reply-To: <183639@nixpkgs.nixlore.dev>
References: <183639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183639#issuecomment-1200335294
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Actually, it looks like the package builds fine on `aarch64-darwin`, so I modified the PR to remove the `platforms` array.
