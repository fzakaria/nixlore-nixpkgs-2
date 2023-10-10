From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.mint-artwork: 1.7.5 -> 1.7.6
Date: Tue, 10 Oct 2023 15:56:05 +0000
Message-ID: <260080.c1755743008@nixpkgs.nixlore.dev>
In-Reply-To: <260080@nixpkgs.nixlore.dev>
References: <260080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260080#issuecomment-1755743008
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably be able to [drop source-code-pro](https://github.com/GNOME/gsettings-desktop-schemas/blob/71f34cf5d7e36dc974ae3eb059cfb5f7da0c2394/schemas/org.gnome.desktop.interface.gschema.xml.in#L166) here since we are now [overriding this](https://github.com/bobby285271/mint-artwork/commit/dcfb443f14fed1c2a36f6bd745d02c0c9991e5cf) for the first time  with 16d8d70a2cc28b50081921f29aedea1b46471cf8
