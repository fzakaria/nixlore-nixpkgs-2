From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma does not pass color theme to gtk 4 apps
Date: Mon, 17 Jan 2022 21:08:45 +0000
Message-ID: <155293.c1014886704@nixpkgs.nixlore.dev>
In-Reply-To: <155293@nixpkgs.nixlore.dev>
References: <155293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155293#issuecomment-1014886704
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that gtk 4 apps do not apply the color theme like gtk 3
https://bugs.kde.org/attachment.cgi?id=145598
