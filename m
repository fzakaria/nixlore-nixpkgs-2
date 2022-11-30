From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openssl_legacy: init and use
Date: Wed, 30 Nov 2022 15:16:38 +0000
Message-ID: <202126.c1332330890@nixpkgs.nixlore.dev>
In-Reply-To: <202126@nixpkgs.nixlore.dev>
References: <202126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202126#issuecomment-1332330890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't like rc4

```
additional info: SASL(-1): generic failure: internal error: failed to init cipher 'rc4'
```
