From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sun, 10 Sep 2023 08:50:51 +0000
Message-ID: <254114.c1712755801@nixpkgs.nixlore.dev>
In-Reply-To: <254114@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#issuecomment-1712755801
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding lilypond to buildInputs?
You can also patch the code with something like `${lilypond}/bin/lilypond`.
