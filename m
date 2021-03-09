From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.soco fails to build
Date: Tue, 09 Mar 2021 01:43:01 +0000
Message-ID: <115466.c793251905@nixpkgs.nixlore.dev>
In-Reply-To: <115466@nixpkgs.nixlore.dev>
References: <115466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115466#issuecomment-793251905
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra builds `release-20.09` twice a day, and if the tested set succeeds, will in turn advance the channel some time after.

https://hydra.nixos.org/jobset/nixos/release-20.09#tabs-evaluations
https://status.nixos.org/
