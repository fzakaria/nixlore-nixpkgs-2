From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.dose3: init 6.1
Date: Thu, 24 Jun 2021 22:28:14 +0000
Message-ID: <126721.c867994234@nixpkgs.nixlore.dev>
In-Reply-To: <126721@nixpkgs.nixlore.dev>
References: <126721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126721#issuecomment-867994234
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was considering postponing this PR until tests are figured out but @anmonteiro has been succesfuly using Dose3 on his overlay:
https://github.com/anmonteiro/nix-overlays/blob/master/ocaml/dose3/default.nix

And it is very similar to what we have here. Despite tests being unavailable for now, the library can still prove useful (I hope).
