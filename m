From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mplus-outline-fonts is broken
Date: Sat, 02 Apr 2022 22:30:12 +0000
Message-ID: <166974.c1086735171@nixpkgs.nixlore.dev>
In-Reply-To: <166974@nixpkgs.nixlore.dev>
References: <166974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166974#issuecomment-1086735171
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not broken, [it was split into two variants](https://search.nixos.org/packages?channel=unstable&query=mplus-outline-fonts), `mplus-outline-fonts.osdnRelease` and `mplus-outline-fonts.githubRelease` with the big redesign upstream. The osdn variant is t he old one and github is the redesign.
