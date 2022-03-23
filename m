From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 07:58:59 +0000
Message-ID: <164712.c1076044200@nixpkgs.nixlore.dev>
In-Reply-To: <164712@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#issuecomment-1076044200
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `pytorch` and/or `pytorch-bin` important enough to have a `pytorch_1_10` and/or `pytorch-bin_1_10`? I'm happy to keep at it, just curious if others would prefer more granular PRs for rolling pytorch ecosystem forward.

My 2c is that I think it's best to avoid the complexity associated with multiple versions if possible, but I'm not a pytorch maintainer so I'll leave that to @junjihashimoto @teh @thoughtpolice and @tscholak.
