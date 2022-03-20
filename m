From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jax: 0.3.4 -> 0.3.4
Date: Sun, 20 Mar 2022 03:05:08 +0000
Message-ID: <164913.c1073155861@nixpkgs.nixlore.dev>
In-Reply-To: <164913@nixpkgs.nixlore.dev>
References: <164913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164913#issuecomment-1073155861
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bug. It thinks there's a new version bc there was a git diff, but the hashes are just in a different format. I'll work on a fix.
