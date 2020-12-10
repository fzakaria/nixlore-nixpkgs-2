From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Thu, 10 Dec 2020 03:09:50 +0000
Message-ID: <93365.c742207109@nixpkgs.nixlore.dev>
In-Reply-To: <93365@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#issuecomment-742207109
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried on macos
Spacevim starts initially with no problem, but on first start it asks the question "basic mode" or "dark powered mode"
Upon choosing dark powered mode it says
```
Error detected while processing function SpaceVim#custom#autoconfig[6]..<SNR>199_menu[39]..<SNR>42_awesome
_mode[4]..<SNR>42_write_to_config:
line   11:
E739: Cannot create directory: /nix/store/ka0166by5ybdin2ibpkqbv10yzipfrlx-init.toml
```
Just leaving it here for information purpose.
