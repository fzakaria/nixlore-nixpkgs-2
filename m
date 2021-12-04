From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: attribute 'gtk3' missing
Date: Sat, 04 Dec 2021 22:10:20 +0000
Message-ID: <141088.c986100528@nixpkgs.nixlore.dev>
In-Reply-To: <141088@nixpkgs.nixlore.dev>
References: <141088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141088#issuecomment-986100528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please make sure you have `home.stateVersion` set appropriately – it is distinct from NixOS `stateVersion`.
