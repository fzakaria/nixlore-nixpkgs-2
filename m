From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: add `--add-post-flags arg`
Date: Sun, 17 Apr 2022 10:52:30 +0000
Message-ID: <131170.r943931468@nixpkgs.nixlore.dev>
In-Reply-To: <131170@nixpkgs.nixlore.dev>
References: <131170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131170#pullrequestreview-943931468
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The description of `--add-flags` seems a bit incorrect. The new flag should also be tested in `pkgs/test/make-wrapper/default.nix`. When that's done, I think we can merge.
