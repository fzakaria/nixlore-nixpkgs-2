From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 4.37.3 -> 4.38.3
Date: Thu, 13 May 2021 16:00:33 +0000
Message-ID: <121500.c840658939@nixpkgs.nixlore.dev>
In-Reply-To: <121500@nixpkgs.nixlore.dev>
References: <121500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121500#issuecomment-840658939
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds and I could run `v2ray` which produced this output:
```
[nix-shell:~/.cache/nixpkgs-review/pr-121500]$ v2ray
V2Ray 4.38.3 (V2Fly, a community-driven edition of V2Ray.) Custom (go1.16.4 linux/amd64)
A unified platform for anti-censorship.
2021/05/13 17:42:39 Using config from STDIN
2021/05/13 17:42:39 [Info] main/jsonem: Reading config: stdin:
```

Not sure how to test it more.... But it seems to work fine.
