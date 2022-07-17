From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criterion: 2.3.3 -> 2.4.1, used prebuilt packge
Date: Sun, 17 Jul 2022 08:23:46 +0000
Message-ID: <181765.r1041093061@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765#pullrequestreview-1041093061
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using a binary package reduces package compatibility, as well as runs the risk of unmet dynamic dependencies due to the way Nix works.
