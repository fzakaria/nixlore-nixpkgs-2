From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nodejs inside docker image using dockerTools.buildImage cannot start in NixOS (but starts in Ubuntu)
Date: Mon, 25 Apr 2022 15:42:54 +0000
Message-ID: <170279.c1108739748@nixpkgs.nixlore.dev>
In-Reply-To: <170279@nixpkgs.nixlore.dev>
References: <170279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170279#issuecomment-1108739748
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Googling leads to links that say that this is due to some ulimits problem. Not sure why nixos docker containers are having this problem.
