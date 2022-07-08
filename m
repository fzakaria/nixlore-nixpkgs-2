From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: 3.1.0 -> 3.1.1
Date: Fri, 08 Jul 2022 10:42:40 +0000
Message-ID: <180540.r1032733732@nixpkgs.nixlore.dev>
In-Reply-To: <180540@nixpkgs.nixlore.dev>
References: <180540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180540#pullrequestreview-1032733732
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, the binary works as expected and reports the version correctly:

```
❯ result/bin/fastly version
Fastly CLI version v3.1.1 (59efd38)
Built with go version go1.17.11 darwin/amd64
```

Reviewed-by: ereslibre <ereslibre@users.noreply.github.com>
