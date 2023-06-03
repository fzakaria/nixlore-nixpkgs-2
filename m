From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE SDDM wrongly shows `nixbld` users after installing nix
Date: Sat, 03 Jun 2023 09:41:13 +0000
Message-ID: <235546.c1574815180@nixpkgs.nixlore.dev>
In-Reply-To: <235546@nixpkgs.nixlore.dev>
References: <235546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235546#issuecomment-1574815180
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I personally would see that here: https://github.com/NixOS/nix/blob/a15b2c01c0bac226ed34d8ba7e10a563c4a54890/scripts/install-multi-user.sh#L702 it's the part where it's explains what it does and what to care for. An extra point for DEs/Login-Manager sounds at least for me kind of reasonable
