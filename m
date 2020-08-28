From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: 3.0 -> 3.1
Date: Fri, 28 Aug 2020 16:58:14 +0000
Message-ID: <96541.c682894768@nixpkgs.nixlore.dev>
In-Reply-To: <96541@nixpkgs.nixlore.dev>
References: <96541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96541#issuecomment-682894768
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With flakes enabled I executed `nix build .#python3Packages.cryptography` and `nix build .#python2Packages.cryptography` and both build processes finished successfully.
