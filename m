From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qtile: 0.22.1 -> 0.23.0
Date: Mon, 25 Sep 2023 09:15:39 +0000
Message-ID: <257211.r1641696459@nixpkgs.nixlore.dev>
In-Reply-To: <257211@nixpkgs.nixlore.dev>
References: <257211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257211#pullrequestreview-1641696459
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qtile-extras` doesn't build, don't know how big of an issue that is (it doesn't seem like a matching release has been made).

The commit messages should include the `python3Packages.` prefix.

Otherwise looks good and runs as expected.
