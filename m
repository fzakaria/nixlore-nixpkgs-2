From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.gio & haskellPackages.gtk Fixes
Date: Sun, 23 Apr 2023 13:00:10 +0000
Message-ID: <227690.r1396905749@nixpkgs.nixlore.dev>
In-Reply-To: <227690@nixpkgs.nixlore.dev>
References: <227690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227690#pullrequestreview-1396905749
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Would be nice if you could split the refactoring and the change into separate commits for review.

Also commit message of `haskellPackages.gio: …` etc. is more appropriate since this change affects all package sets. I also hope you have tested this in other (at least the main) package set(s).
