From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sketchybar: init at 2.4.3
Date: Fri, 11 Feb 2022 09:37:18 +0000
Message-ID: <158754.c1036023467@nixpkgs.nixlore.dev>
In-Reply-To: <158754@nixpkgs.nixlore.dev>
References: <158754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158754#issuecomment-1036023467
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no clue how nix works, but I think this misses the code signature step I use in the brew formula: https://github.com/FelixKratz/homebrew-formulae/blob/82f2990b8828723644a5c6732165c92e1e3d26c2/sketchybar.rb#L28. Else not all permissions can be given to the process appropriately.

Nix handle code signing automatically.
