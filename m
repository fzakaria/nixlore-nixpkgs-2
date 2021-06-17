From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: 1.4.00.7556 -> 1.4.00.13653
Date: Thu, 17 Jun 2021 11:54:06 +0000
Message-ID: <126252.c863175080@nixpkgs.nixlore.dev>
In-Reply-To: <126252@nixpkgs.nixlore.dev>
References: <126252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126252#issuecomment-863175080
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Impossible download this version from Microsoft:

```
building '/nix/store/givwpw09kggm4bb1q8rlranpsmq5fjhv-teams_1.4.00.13653_amd64.deb.drv'...
copying path '/nix/store/60ncgyr2anh1r1h7c7i7p1hz3p56sg0w-cairo-1.16.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/x805vlv62fwqw2k0sskfg7zayshjhf71-pango-1.48.4-dev' from 'https://cache.nixos.org'...

trying https://packages.microsoft.com/repos/ms-teams/pool/main/t/teams/teams_1.4.00.13653_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   153    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download teams_1.4.00.13653_amd64.deb from any mirror
builder for '/nix/store/givwpw09kggm4bb1q8rlranpsmq5fjhv-teams_1.4.00.13653_amd64.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/jzmpp0p6fzlwy7ygzflvshj8f1mxwzym-teams-1.4.00.13653.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jzmpp0p6fzlwy7ygzflvshj8f1mxwzym-teams-1.4.00.13653.drv' failed
 ```
