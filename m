From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ConfigIniFiles: Use buildPerlPackage
Date: Thu, 03 Feb 2022 19:43:18 +0000
Message-ID: <158021.r872330823@nixpkgs.nixlore.dev>
In-Reply-To: <158021@nixpkgs.nixlore.dev>
References: <158021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158021#pullrequestreview-872330823
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build output is a superset of the original derivation, so I see no reason why this wouldn't work.

```
+ .../lib/perl5/5.34.0/x86_64-linux-thread-multi/perllocal.pod
```

Other than that, it's equal.

Reviewed-by: ius <ius@users.noreply.github.com>
