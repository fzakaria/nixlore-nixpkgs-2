From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qt: set QT_PLUGIN_PATH and QML2_IMPORT_PATH when enabled
Date: Fri, 28 Jul 2023 10:19:19 +0000
Message-ID: <211003.c1655443729@nixpkgs.nixlore.dev>
In-Reply-To: <211003@nixpkgs.nixlore.dev>
References: <211003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211003#issuecomment-1655443729
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyinstarlight Yes, it is different. It also happens when one application / dependency uses a patched Qt, especially if using a derivation from nixpkgs-unstable on a nixos-23.05 system
