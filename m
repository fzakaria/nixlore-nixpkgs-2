From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-anthy: init at 5.0.13
Date: Tue, 10 Jan 2023 19:51:53 +0000
Message-ID: <209638.r1242864919@nixpkgs.nixlore.dev>
In-Reply-To: <209638@nixpkgs.nixlore.dev>
References: <209638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209638#pullrequestreview-1242864919
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a promising start, but needs a few things before it'll build and work

You can try running `nix-shell -p nixpkgs-review --run 'nixpkgs-review rev HEAD'` from your nixpkgs checkout to test whether it successfully finds and builds the package or not
