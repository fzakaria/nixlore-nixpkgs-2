From: "laikq" <laikq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzone: init at 1.2.9
Date: Tue, 28 Jul 2020 20:45:36 +0000
Message-ID: <93917.c665273652@nixpkgs.nixlore.dev>
In-Reply-To: <93917@nixpkgs.nixlore.dev>
References: <93917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93917#issuecomment-665273652
X-GitHub-Login: laikq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my perspective, it's looking good. I could install the cursor theme with nix-env, and changed it with lxappearance. Worked. But I think it would be a good idea to split this change into 2 commits, one for icon-slicer and one for openzone-cursors. (And I don't have merge/commit rights, so this PR needs another reviewer)
