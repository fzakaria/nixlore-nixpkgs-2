From: "vegerot" <vegerot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig: 0.9.1 -> 0.10.1
Date: Thu, 12 Jan 2023 22:29:23 +0000
Message-ID: <210324.c1381065216@nixpkgs.nixlore.dev>
In-Reply-To: <210324@nixpkgs.nixlore.dev>
References: <210324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210324#issuecomment-1381065216
X-GitHub-Login: vegerot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sTRAGER I support you.  Have you considered setting the base branch of your PR to #209536 ? 

That has other weirdnesses too, like someone merging this PR before #209536 is merged would mess that PR up.  But it would accurately show the diff.  

Besides, if you believe this PR shouldn’t be merged _now_ (for some reason) then consider marking it as a Draft until then.

Just my opinion, but imo since this PR is getting so much pushback I would change the base branch and mark it as a Draft

Edit: I see you did try changing the branch.  In that case, forget Anderson
