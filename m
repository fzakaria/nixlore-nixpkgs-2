From: "servalcatty" <servalcatty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray: 4.37.3 -> 4.38.3
Date: Thu, 13 May 2021 17:27:28 +0000
Message-ID: <121500.c840711348@nixpkgs.nixlore.dev>
In-Reply-To: <121500@nixpkgs.nixlore.dev>
References: <121500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121500#issuecomment-840711348
X-GitHub-Login: servalcatty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@karolchmist 
> Not sure how to test it more.

There is a test `v2ray.tests.simple-vmess-proxy-test` which covers a common use case. When it builds, it should work.
