From: "JeffreyBenjaminBrown" <JeffreyBenjaminBrown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc3-plugins: init at 3.11.1
Date: Fri, 17 Dec 2021 00:04:10 +0000
Message-ID: <142626.c996288045@nixpkgs.nixlore.dev>
In-Reply-To: <142626@nixpkgs.nixlore.dev>
References: <142626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142626#issuecomment-996288045
X-GitHub-Login: JeffreyBenjaminBrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@agrathwohl I don't know why I did that. I probably monkey-pasted someone else's code. It appears to be unnecessary, because @lilyinstarlight's [recipe](https://github.com/NixOS/nixpkgs/pull/147011), which almost surely* puts mine to shame, [enables Supernova](https://github.com/NixOS/nixpkgs/blob/70e93bc3875e38b07324437a94f241c1137b55e4/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix).

*I'm afraid I still haven't tested it like I promised.
