From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Tue, 19 Jul 2022 19:05:13 +0000
Message-ID: <179961.c1189451482@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1189451482
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet [one is](https://nixpk.gs/pr-tracker.html?pr=169378) in nixos-unstable and [one isn't yet](https://nixpk.gs/pr-tracker.html?pr=179961).

The commit you're pointing to only has the fix, so the breakage was merged earlier: https://github.com/NixOS/nixpkgs/commit/2543ab976c892bbdc5afe5bc05fbdbdce264803d#diff-bf918d7f48f6a34a4a1acb33373dee717cff2c3f5503a7ca41d90e5f289faf1e
