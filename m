From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rt: 4.4.4 -> 5.0.1
Date: Tue, 27 Apr 2021 20:33:40 +0000
Message-ID: <120926.c827910987@nixpkgs.nixlore.dev>
In-Reply-To: <120926@nixpkgs.nixlore.dev>
References: <120926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120926#issuecomment-827910987
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] the rest is to prevent RT from leaking its version all over the internet. May be a good choice so people don't find vulns for that specific version too easily

Thanks for providing more info, and for the work on the patches. :) I'd think patches that remove the RT version from misc places are more suited for upstream, imho.
