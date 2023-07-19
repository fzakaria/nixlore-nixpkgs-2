From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_26: 1.26.5+k3s1 -> 1.26.6+k3s1
Date: Wed, 19 Jul 2023 20:46:12 +0000
Message-ID: <242272.r1537994577@nixpkgs.nixlore.dev>
In-Reply-To: <242272@nixpkgs.nixlore.dev>
References: <242272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242272#pullrequestreview-1537994577
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build looks OK and tests are passing.

Should this upgrade be backported to 23.05? Or do we need to apply the security fix to the version we currently have on 23.05?

Result of `nixpkgs-review pr 242272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- k3s_1_26

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
