From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rpi-gpio2: init at 0.3.0a3
Date: Wed, 15 Jun 2022 15:25:00 +0000
Message-ID: <177524.c1156614051@nixpkgs.nixlore.dev>
In-Reply-To: <177524@nixpkgs.nixlore.dev>
References: <177524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177524#issuecomment-1156614051
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just saw that darwin was failing the CI, we might have to change the platforms attribute if someone complains about it.
I think it's fine to leave as is for now,, we can just keep it in mind for the next round of changes.
