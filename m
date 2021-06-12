From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] llvmPackages_12.compiler-rt: fix build on darwin
Date: Sat, 12 Jun 2021 17:00:57 +0000
Message-ID: <126613.c860080398@nixpkgs.nixlore.dev>
In-Reply-To: <126613@nixpkgs.nixlore.dev>
References: <126613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126613#issuecomment-860080398
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was going by the label and I seem to remember that it was a policy at some point to only merge commits into `release-*` that only caused a single rebuild per platform and doing everything else per `staging-*` — may misremember though.
