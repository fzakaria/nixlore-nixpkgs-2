From: "DavidOliver" <DavidOliver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Mon, 03 Jul 2023 22:13:46 +0000
Message-ID: <105195.c1619207324@nixpkgs.nixlore.dev>
In-Reply-To: <105195@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#issuecomment-1619207324
X-GitHub-Login: DavidOliver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd also like to use Eddie. In the meantime, I've found that `sudo openvpn <openvpn config file downloaded from airvpn's config generator tool>` works well. I believe firewall rules can block traffic other than that of the tun.
