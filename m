From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgen: init at 1.33
Date: Wed, 09 Dec 2020 00:46:30 +0000
Message-ID: <106359.c741338427@nixpkgs.nixlore.dev>
In-Reply-To: <106359@nixpkgs.nixlore.dev>
References: <106359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106359#issuecomment-741338427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106359` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dgen-sdl
```
'/nix/store/fz05qa2qkh5i9jgiy7dkvw040m4b3wgh-dgen-sdl-1.33.tar.gz.drv' failed with exit code 1; last 7 log lines:                                                                                                                                                                                                                                                             trying https://sourceforge.net/projects/dgen-sdl/files/dgen-sdl/1.33/dgen-sdl-1.33.tar.gz
    % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                   Dload  Upload   Total   Spent    Left  Speed
    0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  curl: (22) The requested URL returned error: 404
  error: cannot download dgen-sdl-1.33.tar.gz from any mir
```
