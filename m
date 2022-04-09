From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.pycurl` building failed
Date: Sat, 09 Apr 2022 11:55:08 +0000
Message-ID: <167971.c1093956395@nixpkgs.nixlore.dev>
In-Reply-To: <167971@nixpkgs.nixlore.dev>
References: <167971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167971#issuecomment-1093956395
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fixed by https://github.com/NixOS/nixpkgs/pull/166335 (well it just disables the tests, but it works). Its stuck in staging though
