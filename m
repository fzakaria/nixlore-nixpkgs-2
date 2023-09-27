From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3.pkgs.pygobject-stubs: init at 2.8.0
Date: Wed, 27 Sep 2023 18:48:09 +0000
Message-ID: <249663.rc1339060479@nixpkgs.nixlore.dev>
In-Reply-To: <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev> <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663#discussion_r1339060479
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix

It might be useful to allow configuring what libraries to ship with: https://github.com/NixOS/nixpkgs/pull/218186/files#diff-b61c06d0505866d89c21357a22a9ef0af4d675df4566ae55ddba5497adf1dc0eR36
