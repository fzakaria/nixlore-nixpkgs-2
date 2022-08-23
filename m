From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Create binutils 2.38 holdback set of releases
Date: Tue, 23 Aug 2022 20:19:26 +0000
Message-ID: <187972.c1224808694@nixpkgs.nixlore.dev>
In-Reply-To: <187972@nixpkgs.nixlore.dev>
References: <187972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187972#issuecomment-1224808694
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this change on `binutils-2.39` branch by pinning `linuxPackages.perf` and `bpftools` to old binutils libraries. Both built successfully.

Ready for review.
