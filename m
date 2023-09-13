From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/user-groups: fixup of 5666a378
Date: Wed, 13 Sep 2023 17:27:46 +0000
Message-ID: <254919.c1718035552@nixpkgs.nixlore.dev>
In-Reply-To: <254919@nixpkgs.nixlore.dev>
References: <254919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254919#issuecomment-1718035552
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you! verified that the test does not succeed with the fixup not applied as well. unfortunately it just hangs, but fixing *that* is out of scope here (and will lead to failure by timeout, which is going to be good enough for now)
