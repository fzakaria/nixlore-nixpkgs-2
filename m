From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: adjust isCompatible description
Date: Fri, 26 Feb 2021 22:01:58 +0000
Message-ID: <113982.r599973175@nixpkgs.nixlore.dev>
In-Reply-To: <113982@nixpkgs.nixlore.dev>
References: <113982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113982#pullrequestreview-599973175
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

As a reader unfamiliar with mathematics, I can attest that this description is much more understandable ;)

You may be interested in https://github.com/NixOS/nix/issues/2595, which touches on the nuance of platform compatibility. It can in some cases depend on more specific details of the OS or processor.

Reviewed-by: r-burns <r-burns@users.noreply.github.com>
