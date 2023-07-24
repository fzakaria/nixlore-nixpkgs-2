From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [23.05] trafficserver: add patches for CVE-2022-47184, CVE-2023-33933 & CVE-2023-30631
Date: Mon, 24 Jul 2023 09:51:12 +0000
Message-ID: <245103.r1543106722@nixpkgs.nixlore.dev>
In-Reply-To: <245103@nixpkgs.nixlore.dev>
References: <245103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245103#pullrequestreview-1543106722
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

nixpkgs-review happy on x86_64 and tests succeed. Patches looks fine.

Thanks for dealing with the backports!

Result of `nixpkgs-review pr 245103` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  2 packages built:

- trafficserver
- trafficserver.man

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
