From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Wed, 12 May 2021 13:55:50 +0000
Message-ID: <122723.c839793242@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-839793242
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All checks appear to have passed, but I am trying to run `nixpkgs-review pr 122723` and I am getting an error saying

```
checking for OpenSSL in /nix/store/8iyzxj2ysxnknxc7jrldcsk2zzhv7ff1-openssl-1.1.1k-dev... configure: error: neither static nor dynamic crypto library found in /nix/store/8iyzxj2ysxnknxc7jrldcsk2zzhv7ff1-openssl-1.1.1k-dev
ERROR: /build/source/lib/crypto/configure failed!
```

I am trying to run on this on NixOS.
