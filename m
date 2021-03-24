From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [20.09] Staging
Date: Wed, 24 Mar 2021 17:17:10 +0000
Message-ID: <117191.c806009321@nixpkgs.nixlore.dev>
In-Reply-To: <117191@nixpkgs.nixlore.dev>
References: <117191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117191#issuecomment-806009321
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[16:14] <hexa-> https://support2.windriver.com/index.php?page=security-notices&on=view&id=7055
[16:14] <hexa-> Openssl will release new update on 2021/03/25, it will fix two "High" severity issues. These issues does not affect OpenSSL versions before 1.1.1:
[16:14] <hexa-> CVE-2021-3449: NULL pointer deref in signature_algorithms processing
[16:14] <hexa-> CVE-2021-3450: CA certificate check bypass with X509_V_FLAG_X509_STRICT
...
[18:10] <FRidh> staging-20.09 is almost finished, just in time for another round tomorrow with those fixes...
[18:10] <gchristensen> please don't merge staging until after openssl is released in to channels
```
