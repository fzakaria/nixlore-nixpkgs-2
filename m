From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pyjwt1: 1.7.1 -> 2.1.0
Date: Mon, 13 Sep 2021 19:07:51 +0000
Message-ID: <137668.c918493016@nixpkgs.nixlore.dev>
In-Reply-To: <137668@nixpkgs.nixlore.dev>
References: <137668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137668#issuecomment-918493016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @FRidh how do you feel about excluding `python-modules/<module>/[0-9].*\.nix` paths from being updated in the `update-python-libraries.py`?
