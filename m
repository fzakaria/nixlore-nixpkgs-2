From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: disable static PIE
Date: Thu, 20 May 2021 23:28:23 +0000
Message-ID: <122586.c845548083@nixpkgs.nixlore.dev>
In-Reply-To: <122586@nixpkgs.nixlore.dev>
References: <122586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122586#issuecomment-845548083
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do the mass rebuild on haskell-updates as well, that's no problem, probably better since it doesn't interfere with the staging workflow at all. Just up to @cdepillabout when he has time to wait for Hydra finishing 1-2 days.
