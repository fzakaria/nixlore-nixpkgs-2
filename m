From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.0.3 -> 21.1.1
Date: Mon, 24 May 2021 17:13:20 +0000
Message-ID: <119558.c847202678@nixpkgs.nixlore.dev>
In-Reply-To: <119558@nixpkgs.nixlore.dev>
References: <119558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119558#issuecomment-847202678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't dare trying to improve that.

And `x86_64-darwin` is the main reason why I suggested not using master now, as it's quite loaded on Hydra now and probably will remain so for at least a week.  On `staging-next` most builds haven't finished yet (especially on "slower" platforms), so most should be saved.
