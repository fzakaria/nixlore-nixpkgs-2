From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.hydra-battles: fix version checking logic
Date: Mon, 21 Feb 2022 15:28:02 +0000
Message-ID: <161245.c1046997201@nixpkgs.nixlore.dev>
In-Reply-To: <161245@nixpkgs.nixlore.dev>
References: <161245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161245#issuecomment-1046997201
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can’t `isGe` and co. treat `dev` as +∞?

It would be better if it would, indeed.
