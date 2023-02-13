From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome Keyring No Pinentry Error
Date: Mon, 13 Feb 2023 00:40:23 +0000
Message-ID: <216084.c1427183271@nixpkgs.nixlore.dev>
In-Reply-To: <216084@nixpkgs.nixlore.dev>
References: <216084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216084#issuecomment-1427183271
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnupg.agent.enable = true and reboot

nixos-rebuild switch doesn't work, needs to be reboot
