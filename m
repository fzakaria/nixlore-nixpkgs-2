From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonvpn-gui: init at 2.1.1
Date: Mon, 20 Jul 2020 08:44:27 +0000
Message-ID: <93276.c660891901@nixpkgs.nixlore.dev>
In-Reply-To: <93276@nixpkgs.nixlore.dev>
References: <93276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93276#issuecomment-660891901
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left the naming of the package as `protonvpn-linux-cli` and `protonvpn-linux-gui` regardless the attribute name is now `protonvpn-cli` and `protonvpn-gui`. These attributes can point to different derivations on different platforms, so in general having shorter names should be fine.
