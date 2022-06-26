From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.15.5 -> 4.16.2
Date: Sun, 26 Jun 2022 22:18:26 +0000
Message-ID: <179258.c1166661282@nixpkgs.nixlore.dev>
In-Reply-To: <179258@nixpkgs.nixlore.dev>
References: <179258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179258#issuecomment-1166661282
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation fails with
```
missing file: '/build/samba-4.16.2/bin/default/third_party/heimdal/lib/asn1/asn1_kx509_asn1.c'
```
