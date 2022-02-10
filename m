From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 07:55:09 +0000
Message-ID: <158245.c1034598310@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1034598310
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yipengsun I started using Nix/NixOS just two weeks ago, so I have no idea how to write package definitions in such a way that makes them customizable by the user. So I don't know how it's done technically, but I kinda agree with you.

Most users don't use all of the widgets offered by `vicious`, so it makes sense to have all of them available by default, but still being able to turn them off if you want.
