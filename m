From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Erlang 24 fails to build with default openssl package
Date: Sun, 12 Mar 2023 01:20:55 +0000
Message-ID: <218575.c1465064826@nixpkgs.nixlore.dev>
In-Reply-To: <218575@nixpkgs.nixlore.dev>
References: <218575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218575#issuecomment-1465064826
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on latest master 69326363f710ba45d722fa4e1e57d78b01a1513c

```
nix-build -A erlangR24
/nix/store/d97cmkp1zdghzwccrfr2a4whi33qyid4-erlang-24.3.4.9
```

I havent tried your specific version of erlang, do you need to use that specific version ?
