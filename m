From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faas-cli: 0.14.6 -> 0.14.7
Date: Wed, 21 Sep 2022 21:17:39 +0000
Message-ID: <192280.c1254237543@nixpkgs.nixlore.dev>
In-Reply-To: <192280@nixpkgs.nixlore.dev>
References: <192280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192280#issuecomment-1254237543
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shell completion is available but missing from package.

Test with:
> $ ./results/faas-cli/bin/faas-cli completion --shell bash
