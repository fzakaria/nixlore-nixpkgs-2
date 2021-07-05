From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All audio output devices gone after recent update
Date: Mon, 05 Jul 2021 15:38:46 +0000
Message-ID: <128893.c874199784@nixpkgs.nixlore.dev>
In-Reply-To: <128893@nixpkgs.nixlore.dev>
References: <128893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128893#issuecomment-874199784
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same problem here!

`pulseaudio` and `pipewire` tested!

- system: `"x86_64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11pre300226.20887e4bbfd (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre300226.20887e4bbfd"`
 - channels(matthew): `"home-manager, nixos-21.11pre300226.20887e4bbfd, nixpkgs-21.11pre300283.f930ea227ce"`
 - nixpkgs: `/home/matthew/.nix-defexpr/channels/nixpkgs`
