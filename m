From: "trepetti" <trepetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Wed, 02 Dec 2020 22:58:57 +0000
Message-ID: <100653.c737546961@nixpkgs.nixlore.dev>
In-Reply-To: <100653@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#issuecomment-737546961
X-GitHub-Login: trepetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then try `nix-env -i unstable.marker`. You may not be in the `nix.allowedUsers` list. Also make sure you run `nix-channel --update`--forgot to mention that.
