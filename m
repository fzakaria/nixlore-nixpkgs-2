From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] lasso: Fix signature verification in AuthnResponse messages
Date: Wed, 02 Jun 2021 18:31:48 +0000
Message-ID: <125385.c853285276@nixpkgs.nixlore.dev>
In-Reply-To: <125385@nixpkgs.nixlore.dev>
References: <125385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125385#issuecomment-853285276
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how to test this other than `nixpkgs-review`, which is happy for me, nixos x86_64.

Patch looks sensible and the delta between 2.6.1 and the patch looks like very minor stuff (this commit's parent is actually tagged 2.6.1.3)
