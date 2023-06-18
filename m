From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sun, 18 Jun 2023 00:35:19 +0000
Message-ID: <238177.c1595909864@nixpkgs.nixlore.dev>
In-Reply-To: <238177@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#issuecomment-1595909864
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 238177` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  16 packages built:

- firmware-updater
- firmware-updater.debug
- fluffychat
- fluffychat.debug
- flutter
- flutter-unwrapped (flutterPackages.stable)
- flutter-unwrapped.cache (flutterPackages.stable.cache)
- flutter2
- flutter2-unwrapped (flutterPackages.v2)
- flutter2-unwrapped.cache (flutterPackages.v2.cache)
- flutter37
- flutter37-unwrapped (flutterPackages.v37)
- flutter37-unwrapped.cache (flutterPackages.v37.cache)
- hover
- yubioath-flutter
- yubioath-flutter.debug
