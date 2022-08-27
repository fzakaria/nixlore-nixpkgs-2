From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Sat, 27 Aug 2022 03:31:23 +0000
Message-ID: <187893.c1229112739@nixpkgs.nixlore.dev>
In-Reply-To: <187893@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#issuecomment-1229112739
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (cherry picked from commit https://github.com/NixOS/nixpkgs/commit/47016de7effddab56c374598de8de7c704543c84)
> (cherry picked from commit https://github.com/NixOS/nixpkgs/commit/6b6a73f53e600267d4016775270a2e770178d4e6)
> (cherry picked from commit https://github.com/NixOS/nixpkgs/commit/8fb01fab4f38dbcf6e5e55a786aef0d77fe28865)

Not sure how I feel about these in the Go bumps' descriptions (ideally it would just be the last commit, we don't care about the intermediate state), but I thought asking you to change it would be way too nit-picky of me since it doesn't matter in any actual way 😅

Curious: did you add that manually, or did Git do it? If it was a conscious choice, why did you think that was preferable to having one cherry-pick note, or even none at all?
