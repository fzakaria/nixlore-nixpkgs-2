From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datasets: fix for dill 0.3.6
Date: Tue, 15 Nov 2022 19:43:04 +0000
Message-ID: <201361.c1315784457@nixpkgs.nixlore.dev>
In-Reply-To: <201361@nixpkgs.nixlore.dev>
References: <201361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201361#issuecomment-1315784457
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for doing this, and I'm sorry for the inconvenience!

This duplicates https://github.com/NixOS/nixpkgs/pull/201298, so merging either one would work. As requested, I'm adding passthru tests to dill that includes this package: https://github.com/NixOS/nixpkgs/pull/201356.
