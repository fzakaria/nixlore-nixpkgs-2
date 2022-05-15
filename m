From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: install default config
Date: Sun, 15 May 2022 22:08:39 +0000
Message-ID: <172896.c1127059458@nixpkgs.nixlore.dev>
In-Reply-To: <172896@nixpkgs.nixlore.dev>
References: <172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172896#issuecomment-1127059458
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails with
```
proxychains-ng> make: *** No rule to make target '/nix/store/hz9y82pmhjnjpp4kqg5j1mpvmywn7b1n-proxychains-ng-4.16/share/zsh/site_functions/_proxychains4', needed by 'install-zsh-completion'.  Stop.
```
