From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Evolution ews: wrap evolution and evolution data server, fix nixos module.
Date: Wed, 20 Jan 2021 18:47:04 +0000
Message-ID: <103135.c763855683@nixpkgs.nixlore.dev>
In-Reply-To: <103135@nixpkgs.nixlore.dev>
References: <103135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103135#issuecomment-763855683
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmh enabling `services.gnome3.gnome-keyring.enable = true;` when evolution is enable makes sense, but is seahorse really required ?
