From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] pkgs.formats: wrap lib.generators.toINIWithGlobalSection in pkgs.formats.ini
Date: Tue, 18 Apr 2023 09:23:40 +0000
Message-ID: <201686.c1512754305@nixpkgs.nixlore.dev>
In-Reply-To: <201686@nixpkgs.nixlore.dev>
References: <201686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201686#issuecomment-1512754305
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil Could you take a look at this? I think it would be important to support global INI sections in nixpkgs, as they are quite commonly (ab-)used in the wild.

@tim-tx I think it would be good to add some tests as well.
