From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyxeoma: 1.4.1 -> 1.4.2
Date: Fri, 05 Mar 2021 19:38:36 +0000
Message-ID: <115196.c791637090@nixpkgs.nixlore.dev>
In-Reply-To: <115196@nixpkgs.nixlore.dev>
References: <115196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115196#issuecomment-791637090
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff @SuperSandro2000 please look if the version is not already on staging-next (Python updates were merged there recently). Or use base16 hash format like python update script does. Otherwise this causes merge conflicts: https://github.com/NixOS/nixpkgs/pull/105153#issuecomment-791595321.
