From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add option `--use-remote-sudo-activate`
Date: Thu, 09 Dec 2021 15:00:53 +0000
Message-ID: <109046.c989932449@nixpkgs.nixlore.dev>
In-Reply-To: <109046@nixpkgs.nixlore.dev>
References: <109046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109046#issuecomment-989932449
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also facing this issue, currently the solution is either to deploy with a separate script, or have paswordless sudo which is a major security issue IMO.
