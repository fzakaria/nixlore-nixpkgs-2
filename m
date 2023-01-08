From: "okpedersen" <okpedersen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: 4.0.4785 -> 4.0.4915
Date: Sun, 08 Jan 2023 09:56:25 +0000
Message-ID: <209593.c1374782782@nixpkgs.nixlore.dev>
In-Reply-To: <209593@nixpkgs.nixlore.dev>
References: <209593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209593#issuecomment-1374782782
X-GitHub-Login: okpedersen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee Looks like this PR adds support for `aarch64-darwin` and removes support for `x86_64-darwin`. Re-added support for `x86_64-darwin` here: https://github.com/NixOS/nixpkgs/commit/300afaa371a974ba9d31fcdbc4bf45f58fceef25. Feel free to cherry-pick that commit into this PR.
