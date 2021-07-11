From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseeffects,easyeffects: 5.0.3 -> 6.0.0
Date: Sun, 11 Jul 2021 16:42:04 +0000
Message-ID: <129564.c877830114@nixpkgs.nixlore.dev>
In-Reply-To: <129564@nixpkgs.nixlore.dev>
References: <129564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129564#issuecomment-877830114
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean this line?
```nix
caddy1 = throw "caddy 1.x has been removed from nixpkgs, as it's unmaintained: https://github.com/caddyserver/caddy/blob/master/.github/SECURITY.md#supported-versions"; # added 2020-10-02
```
