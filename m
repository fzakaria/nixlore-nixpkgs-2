From: "sachinchaudhary1808" <sachinchaudhary1808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sat, 21 Sep 2024 04:57:36 +0000
Message-ID: <249364.c2365001418@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2365001418
X-GitHub-Login: sachinchaudhary1808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why do i get attribute wayland missing this config ?

```
  services.espanso = {
    enable = true;
    package = pkgs.espanso-wayland;
  };
  ```
