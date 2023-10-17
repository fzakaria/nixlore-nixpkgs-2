From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.6.2 -> 1.7.2
Date: Tue, 17 Oct 2023 18:05:18 +0000
Message-ID: <253133.r1683035304@nixpkgs.nixlore.dev>
In-Reply-To: <253133@nixpkgs.nixlore.dev>
References: <253133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253133#pullrequestreview-1683035304
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

nixpkgs-review is being a bit grumpy, so a review of the diff will have to do for now:

The switch from gnu savannah to github is mentioned [here](https://github.com/libunwind/libunwind/discussions/629), but not discussed.

* The removed patch is tagged in 1.7.2
* loongarch64-linux is added in https://github.com/libunwind/libunwind/pull/316

changelog:
* https://github.com/libunwind/libunwind/releases/tag/v1.7.0
* https://github.com/libunwind/libunwind/releases/tag/v1.7.1
* https://github.com/libunwind/libunwind/releases/tag/v1.7.2
