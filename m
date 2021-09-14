From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: 1.2.0.2 -> 1.3.0.1
Date: Tue, 14 Sep 2021 22:44:14 +0000
Message-ID: <137816.c919563318@nixpkgs.nixlore.dev>
In-Reply-To: <137816@nixpkgs.nixlore.dev>
References: <137816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137816#issuecomment-919563318
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma It might not be necessary to write our own wrapper, I think  `alsa-plugins-wrapper` already does this (https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/alsa-project/alsa-plugins/wrapper.nix)
