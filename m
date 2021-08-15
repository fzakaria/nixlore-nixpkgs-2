From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emote: init at 2.0.0
Date: Sun, 15 Aug 2021 02:44:03 +0000
Message-ID: <134096.r730144418@nixpkgs.nixlore.dev>
In-Reply-To: <134096@nixpkgs.nixlore.dev>
References: <134096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134096#pullrequestreview-730144418
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for python applications we prefer calling the package from python-packages.nix and then using toPythonApplication in top-level.
