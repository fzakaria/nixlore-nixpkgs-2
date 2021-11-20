From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.nbclient: remove entry point
Date: Sat, 20 Nov 2021 20:30:45 +0000
Message-ID: <146151.c974707468@nixpkgs.nixlore.dev>
In-Reply-To: <146151@nixpkgs.nixlore.dev>
References: <146151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146151#issuecomment-974707468
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's odd. I thought I'd have at least built this PR, but apparently it never worked in the first place? Maybe I only built `jupyter`, wrongly expecting nbclient to be a dependency of it. Will open a reverting PR.
