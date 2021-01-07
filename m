From: "stevana" <stevana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Thu, 07 Jan 2021 16:09:53 +0000
Message-ID: <105815.c756212626@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-756212626
X-GitHub-Login: stevana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I can't tell if that is your bot/script being buggy or if I broke something in my last commit (seems unlikely?)

(When I run `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 105815"` I get `urllib.error.HTTPError: HTTP Error 401: Unauthorized`)
