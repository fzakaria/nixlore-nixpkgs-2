From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chickenPackages: reduce brokenOnDarwin
Date: Wed, 12 Apr 2023 12:33:11 +0000
Message-ID: <225889.c1505196268@nixpkgs.nixlore.dev>
In-Reply-To: <225889@nixpkgs.nixlore.dev>
References: <225889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225889#issuecomment-1505196268
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 225889` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- chickenPackages_5.chickenEggs.glls
- chickenPackages_5.chickenEggs.hypergiant
- chickenPackages_5.chickenEggs.noise

  5 packages built:

- chickenPackages_5.chickenEggs.ezd
- chickenPackages_5.chickenEggs.gl-type
- chickenPackages_5.chickenEggs.gl-utils
- chickenPackages_5.chickenEggs.iconv
- chickenPackages_5.chickenEggs.scheme2c-compatibility
