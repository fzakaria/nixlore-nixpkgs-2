From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tt-rss: 2021-01-29 -> 2021-06-23 and modules/tt-rss: updated config.php creation
Date: Sat, 03 Jul 2021 14:04:13 +0000
Message-ID: <128141.c873412552@nixpkgs.nixlore.dev>
In-Reply-To: <128141@nixpkgs.nixlore.dev>
References: <128141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128141#issuecomment-873412552
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I had to restart php-fpm. Could you add the config to https://search.nixos.org/options?channel=21.05&show=systemd.services.%3Cname%3E.restartTriggers&from=0&size=50&sort=relevance&query=systemd+service+restart for the php fpm service?
