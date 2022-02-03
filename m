From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procdump: enable parallel building
Date: Thu, 03 Feb 2022 20:42:32 +0000
Message-ID: <157816.r872388901@nixpkgs.nixlore.dev>
In-Reply-To: <157816@nixpkgs.nixlore.dev>
References: <157816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157816#pullrequestreview-872388901
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok upstream merged the proposed changes. It builds and runs.

Result of `nixpkgs-review pr 157816` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- procdump

---

@trofi > could you update this to fetch the patch from upstream commit id `eb746130914f800d72038b529d9035454fcd3dc7` instead of the PR patch diff?
