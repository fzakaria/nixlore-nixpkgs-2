From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 0.9.1 -> 0.7.9
Date: Fri, 03 Feb 2023 00:51:24 +0000
Message-ID: <207070.c1414564764@nixpkgs.nixlore.dev>
In-Reply-To: <207070@nixpkgs.nixlore.dev>
References: <207070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207070#issuecomment-1414564764
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank [Hydra](https://hydra.nixos.org/build/207625427/nixlog/1) shows spacy is currently breaking  (via thinc) because of the blis version, this pull gets thinc building but then spacy needs the wasabi update linked above.
