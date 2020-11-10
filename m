From: "zyansheep" <zyansheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral-gui: 1.2.1 -> 1.2.2
Date: Tue, 10 Nov 2020 18:27:03 +0000
Message-ID: <103327.r527486532@nixpkgs.nixlore.dev>
In-Reply-To: <103327@nixpkgs.nixlore.dev>
References: <103327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103327#pullrequestreview-527486532
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It builds correctly, but maestral-qt doesn't play well with nix-review's read-only filesystem. It should work normally though. Maestral cli seems to function properly as well.

Reviewed-by: zyansheep <zyansheep@users.noreply.github.com>
