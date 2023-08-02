From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.05] byacc: 20230219 -> 20230521
Date: Wed, 02 Aug 2023 02:02:39 +0000
Message-ID: <246684.c1661374175@nixpkgs.nixlore.dev>
In-Reply-To: <246684@nixpkgs.nixlore.dev>
References: <246684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246684#issuecomment-1661374175
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @majiru have you tested?

I have tested that `rc`, `zmap`, and `byacc` itself on nixos-23.05 and confirmed basic functionality. I think this is all the programs using `byacc` based on the nixpkgs-review posted in the original update pr. Let me know if there is something I missed
