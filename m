From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boehmgc: 8.0.4 -> 8.0.6
Date: Thu, 07 Oct 2021 20:54:49 +0000
Message-ID: <140800.c938148654@nixpkgs.nixlore.dev>
In-Reply-To: <140800@nixpkgs.nixlore.dev>
References: <140800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140800#issuecomment-938148654
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I just noticed this is your first PR here. You can add yourself to the `meta.maintainers` list near the bottom of the file if you like. It indicates to other developers that you can help with packaging issues and some of Nixpkgs' tooling can pick up on it. For instance, the r-ryantm update bot will mention the maintainers its PRs and the OfBorg bot will add a "by-maintainer" label which adds trust. You can read more [on the unofficial wiki](https://nixos.wiki/wiki/Nixpkgs/Contributing#Becoming_a_Nixpkgs_maintainer).
If you're not sure about it or change your mind, that's ok too, but it's not much of a commitment anyway, judging from experience.

If you want to add yourself to the list, you can do so in two separate commits. First for the [global list](https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix) and another for the package.
