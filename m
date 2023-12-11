From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/avahi-daemon: resolve mdns over only over ipv4
Date: Mon, 11 Dec 2023 06:53:58 +0000
Message-ID: <258424.c1849428869@nixpkgs.nixlore.dev>
In-Reply-To: <258424@nixpkgs.nixlore.dev>
References: <258424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258424#issuecomment-1849428869
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes an eval warning: `trace: Obsolete option `services.avahi.nssmdns' is used. It was renamed to `services.avahi.nssmdns4'.`
