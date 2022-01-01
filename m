From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] buildGoModule: use proxyVendor instead of runVend
Date: Sat, 01 Jan 2022 03:45:34 +0000
Message-ID: <152935.c1003497216@nixpkgs.nixlore.dev>
In-Reply-To: <152935@nixpkgs.nixlore.dev>
References: <152935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152935#issuecomment-1003497216
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these didn't even need `runVend`... I'll fix them on master so they can be dropped from this PR.

https://github.com/NixOS/nixpkgs/pull/153031
https://github.com/NixOS/nixpkgs/pull/153032
