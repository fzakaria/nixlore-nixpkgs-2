From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.05 without linux5.15] Kernels 2021-11-06
Date: Thu, 11 Nov 2021 12:29:25 +0000
Message-ID: <145358.c966263649@nixpkgs.nixlore.dev>
In-Reply-To: <145358@nixpkgs.nixlore.dev>
References: <145358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145358#issuecomment-966263649
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145358` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- linuxPackages.kernel
- linuxPackages_5_4.kernel
- linuxPackages_latest.kernel

merging because the current 5_10 kernel is unusable for some
