From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.autopep8: 1.7.1 -> 2.0.0
Date: Thu, 10 Nov 2022 19:52:01 +0000
Message-ID: <198486.c1310820477@nixpkgs.nixlore.dev>
In-Reply-To: <198486@nixpkgs.nixlore.dev>
References: <198486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198486#issuecomment-1310820477
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `toml` dependency was replaced by `tomli` (already in 1.7.1), this was causing me some headache earlier. Would be nice to fix this in this update: https://github.com/hhatto/autopep8/releases/tag/v1.7.1
> 
>     * Use tomli in place of unmaintained toml package by @mgorny in [Use tomli in place of unmaintained toml package hhatto/autopep8#629](https://github.com/hhatto/autopep8/pull/629)

See https://github.com/NixOS/nixpkgs/pull/200578
