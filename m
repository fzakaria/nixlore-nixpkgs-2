From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Thu, 28 Sep 2023 21:11:39 +0000
Message-ID: <257890.c1740011503@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#issuecomment-1740011503
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm willing to test this, but I'm not sure how. `nix repl` and `nix-shell -p bash` already work without a problem in Pycharm Pro 2023.2.1, whithout this PR.
