From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: init at 0.9
Date: Sun, 21 Aug 2022 17:38:00 +0000
Message-ID: <187771.c1221590130@nixpkgs.nixlore.dev>
In-Reply-To: <187771@nixpkgs.nixlore.dev>
References: <187771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187771#issuecomment-1221590130
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current default location for the database is /usr/share/secureboot which is not great since we don't have a /usr/share.

I can patch this, I guess `/etc/secureboot` is a good place, do you agree?
