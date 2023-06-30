From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations #2
Date: Fri, 30 Jun 2023 13:16:21 +0000
Message-ID: <240715.c1614638792@nixpkgs.nixlore.dev>
In-Reply-To: <240715@nixpkgs.nixlore.dev>
References: <240715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240715#issuecomment-1614638792
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 240715` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
