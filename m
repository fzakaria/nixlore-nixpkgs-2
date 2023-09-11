From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.attrsToList: add function
Date: Mon, 11 Sep 2023 10:44:50 +0000
Message-ID: <254452.c1713631018@nixpkgs.nixlore.dev>
In-Reply-To: <254452@nixpkgs.nixlore.dev>
References: <254452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254452#issuecomment-1713631018
X-GitHub-Login: osnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As requested by @roberth in the other PR, I also added documentation on duplicate pruning behaviour of `builtins.listToAttrs`, together with a corresponding test.
