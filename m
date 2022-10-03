From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage-env: remove xorg.libxshmfence
Date: Mon, 03 Oct 2022 14:38:03 +0000
Message-ID: <194230.c1265546645@nixpkgs.nixlore.dev>
In-Reply-To: <194230@nixpkgs.nixlore.dev>
References: <194230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194230#issuecomment-1265546645
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test this, nixpkgs-review wants to download 18 GB packages... i don't think that is useful and i don't have so much free disk space.

> 72 packages updated:
> altair anki Anytype appimage-run appimage-run-tests beekeeper-studio betterdiscord-installer bloomrpc bootstrap-studio buttercup-desktop caprine chain-desktop-wallet chrysalis cider cozydrive davinci-resolve devdocs-desktop ElectronMail electronplayer firefly-desktop flexoptix-app framesh fspy heroic irccloud joplin-desktop keeweb lbry-desktop ldtk ledger-live-desktop lens losslesscut lunar-client marktext mathpix-snipping-tool mobilecoin-wallet molotov MyCrypto neo4j-desktop notable notion-app-enhanced-v2.0.18 nuclear-v0.6.6 octant-desktop p3x-onenote passky-desktop Patchwork plexamp radicle-upstream rambox rambox-pro raven-reader remnote saleae-logic session-desktop sonixd standardnotes station steam-rom-manager Sylk timeular trezor-suite tusk uhk-agent uhk-udev-rules unityhub via vial wootility ytmdesktop zecwallet-lite zettlr zulip

I hope it's not secretly a needed dependency for any of these.
