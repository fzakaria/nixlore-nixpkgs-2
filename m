From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 applications: Plugin uses incompatible Qt library
Date: Wed, 03 May 2023 01:34:08 +0000
Message-ID: <227795.c1532350754@nixpkgs.nixlore.dev>
In-Reply-To: <227795@nixpkgs.nixlore.dev>
References: <227795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227795#issuecomment-1532350754
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See bottom of log at https://discourse.nixos.org/t/gpt4all-nix-derivation/27744/3 (I did not poke at it myself so it's possible something else is going on there)

I didn't really care much about the cosmetic warning messages and did consider just removing the `QML2_IMPORT_PATH` var. I don't remember the exact reason it was added in the first place and am not all that familiar with Qt internals
