From: "scolobb" <scolobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] oh-my-zsh: cleanups, don't require perl in pygmalion theme anymore
Date: Fri, 28 Aug 2020 21:10:04 +0000
Message-ID: <96532.c683147889@nixpkgs.nixlore.dev>
In-Reply-To: <96532@nixpkgs.nixlore.dev>
References: <96532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96532#issuecomment-683147889
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @flokli for the PR.  I don't have any particular issues with it.

Upstream for Oh My Zsh seems to move quite quickly and this Nix package is automatically updated, so I'd say that applying the patch won't be necessary very soon.  Maybe add a TODO comment reminding to remove the patch application once your change is merged upstream.
