From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapGAppsHook4: fix gtk4 for the wrong system
Date: Tue, 11 Jul 2023 01:00:21 +0000
Message-ID: <242720.c1629938397@nixpkgs.nixlore.dev>
In-Reply-To: <242720@nixpkgs.nixlore.dev>
References: <242720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242720#issuecomment-1629938397
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it builds !
```
pr-242720/nixpkgs]$ nix-build -A pkgsCross.aarch64-multiplatform.gnome.zenity
/nix/store/lhg42m18ayql73lrwqfrwkjqqdcnckmh-zenity-aarch64-unknown-linux-gnu-3.99.0

```
