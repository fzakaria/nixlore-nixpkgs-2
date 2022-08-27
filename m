From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Sat, 27 Aug 2022 09:33:26 +0000
Message-ID: <187893.c1229159151@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#issuecomment-1229159151
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Curious: did you add that manually, or did Git do it? If it was a conscious choice, why did you think that was preferable to having one cherry-pick note, or even none at all?

I squashed the go bumps into a single one and figured that it's still reasonable to keep the references to the original commit**s**, so I left all of them on purpose.

May not be the prettiest solution, but is still rather useful IMHO.
