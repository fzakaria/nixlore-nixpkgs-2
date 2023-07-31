From: "max-amb" <max-amb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: atlauncher
Date: Mon, 31 Jul 2023 09:13:27 +0000
Message-ID: <243836.c1657980290@nixpkgs.nixlore.dev>
In-Reply-To: <243836@nixpkgs.nixlore.dev>
References: <243836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243836#issuecomment-1657980290
X-GitHub-Login: max-amb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is currently in the `unstable` channel under name [atlauncher](https://search.nixos.org/packages?channel=unstable&show=atlauncher&from=0&size=50&sort=relevance&type=packages&query=atlauncher) so to obtain it you could either:
- switch channel to `unstable` detailed [here](https://nixos.wiki/wiki/Nix_channels) and more if you just want to copy-paste [here](https://stackoverflow.com/questions/41230430/how-do-i-upgrade-my-system-to-nixos-unstable)
- switch to `unstable` for specifically `atlauncher`, details on how to do this [here](https://discourse.nixos.org/t/installing-multiple-packages-from-unstable-channel-in-configuration-nix/19271/2), but be aware this option is risky and the package may not work due to graphics drivers and such

Let me know if you have any questions, otherwise I will close this issue.
