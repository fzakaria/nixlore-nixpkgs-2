From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activemq: 5.16.0 -> 5.16.1
Date: Wed, 10 Feb 2021 21:18:05 +0000
Message-ID: <111142.c777042504@nixpkgs.nixlore.dev>
In-Reply-To: <111142@nixpkgs.nixlore.dev>
References: <111142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111142#issuecomment-777042504
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks okay on my end.

Note this fixes CVE-2020-13947 and CVE-2021-26117.

https://activemq.apache.org/activemq-5016001-release

Result of `nixpkgs-review pr 111142` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- activemq
