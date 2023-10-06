From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geph.{cli,gui}: 4.7.8 -> 4.10.1
Date: Fri, 06 Oct 2023 18:57:09 +0000
Message-ID: <221156.r1662632699@nixpkgs.nixlore.dev>
In-Reply-To: <221156@nixpkgs.nixlore.dev>
References: <221156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221156#pullrequestreview-1662632699
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't have time to adequately getting around to verifying this

Because both that geph currently does not build/work and that already-merged packages (e.g. pot) will need to be evaluated too to determine if this FOD is stable, there's no reason to hold this up over it and I will just come back to this derivation when I come back to pot and others that use this FOD hack

I'll approve this change for now and will probably open a new issue about investigating these FODs later

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
