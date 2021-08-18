From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Wed, 18 Aug 2021 20:51:45 +0000
Message-ID: <134404.c901422106@nixpkgs.nixlore.dev>
In-Reply-To: <134404@nixpkgs.nixlore.dev>
References: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404#issuecomment-901422106
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sadly with the new hspec version I'm no longer able to use overrideScope, since it ends in an infinite recursion. will push the new changes though
