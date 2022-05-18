From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Heroic Games Launcher Cannot see other installed protons, nor use proton
Date: Wed, 18 May 2022 23:59:38 +0000
Message-ID: <171077.c1130776204@nixpkgs.nixlore.dev>
In-Reply-To: <171077@nixpkgs.nixlore.dev>
References: <171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171077#issuecomment-1130776204
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, today I will throw an updated version on [NUR](https://nur.nix-community.org/repos/wolfangaukang/), but using the .deb instead of the AppImage so I can customize the internals. The idea is using `legendary` and `gogdl` from nixpkgs and my NUR repo respectively and patching some of the code from the `app.asar`. Can you please try from it and see how it goes @jrgiacone?
