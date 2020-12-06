From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.odoc: 1.5.1 -> 1.5.2
Date: Sun, 06 Dec 2020 15:48:57 +0000
Message-ID: <106069.r545719578@nixpkgs.nixlore.dev>
In-Reply-To: <106069@nixpkgs.nixlore.dev>
References: <106069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106069#pullrequestreview-545719578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`odoc` 1.5.2 requires markup >= 1.0.0 whereas we only have markup 0.8.2. ~~We would need to update that first.~~ Still needs to be added as a dependency.
