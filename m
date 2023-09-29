From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 23.1.7 -> 23.2.1
Date: Fri, 29 Sep 2023 12:31:24 +0000
Message-ID: <258017.c1740817147@nixpkgs.nixlore.dev>
In-Reply-To: <258017@nixpkgs.nixlore.dev>
References: <258017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258017#issuecomment-1740817147
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like I should know this, but do we have our policy for mesa releases documented? I skimmed the comments in the `mesa/default.nix` and the manual and didn't see it. If I recall, it's something along the lines of waiting for ... odd-numbered bugfix releases? (Which I understand in this case is flipped due to the mis-tag upstream.)

Or is it just any non-initial release of a new major ("minor" semver) version?
