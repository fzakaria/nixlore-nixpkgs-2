From: "Mertzenich" <Mertzenich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dra: init at 2022-08-13
Date: Sun, 09 Apr 2023 17:12:37 +0000
Message-ID: <224041.c1501173175@nixpkgs.nixlore.dev>
In-Reply-To: <224041@nixpkgs.nixlore.dev>
References: <224041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224041#issuecomment-1501173175
X-GitHub-Login: Mertzenich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this a fork of https://github.com/LukeSmithxyz/vul, and is it really a useful package?

Its providing a different translation so I would say it's useful, however upon second look I have [found a fork](https://github.com/thenewmantis/bbl) which supports multiple translations which seems like it will be more useful (provides all of the features of `vul` this package, and more. I think I'll close this and package that instead.
