From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Mon, 03 Jul 2023 15:56:39 +0000
Message-ID: <241277.c1618764152@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#issuecomment-1618764152
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is correct. It should be sufficient to stick an empty object {} in ~/config/ironbar/config.json for now

that indeed fixed it but a fancier default would be more enticing ;)

is the pkgs/applications/misc/ironbar/xdg-data-dirs.patch patch gonna stay ?
