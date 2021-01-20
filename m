From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi Imager
Date: Wed, 20 Jan 2021 11:24:04 +0000
Message-ID: <108538.c763537267@nixpkgs.nixlore.dev>
In-Reply-To: <108538@nixpkgs.nixlore.dev>
References: <108538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108538#issuecomment-763537267
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just so you know, it might take some time for changes to appear in the channels, see this quote from the [NixOS Wiki](https://nixos.wiki/wiki/Nixpkgs/Update_a_package#Waiting_for_your_changes_to_appear_on_the_nix_channel)

> If your pull request is accepted, your changes will be part of NixOS/nixpkgs.
Once the changes enter the official repository they are more likely to be seen and probably used by other users.
In addition to that, if they enter the master branch, Hydra will eventually build the improved versions or new packages, and then the resulting binaries will be available on the NixOS channel.
