From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsapp-for-linux: 1.1.5 -> 1.2.0
Date: Tue, 17 Aug 2021 22:01:40 +0000
Message-ID: <134535.r732263403@nixpkgs.nixlore.dev>
In-Reply-To: <134535@nixpkgs.nixlore.dev>
References: <134535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134535#pullrequestreview-732263403
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Executing the built binary yields #126485 to me. Is this an issue with packaging? I have tried setting `services.gnome.glib-networking.enable = true;` without luck.
