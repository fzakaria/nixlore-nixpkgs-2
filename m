From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsMacPort: 8.0 -> 8.2
Date: Sun, 18 Apr 2021 18:49:57 +0000
Message-ID: <119767.r638357469@nixpkgs.nixlore.dev>
In-Reply-To: <119767@nixpkgs.nixlore.dev>
References: <119767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119767#pullrequestreview-638357469
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM

```
emacsMacport: Ask if output path libexec (10.3M) could be split with outputs = [ ... "lib" ];
emacsMacport: Ask if output path share/info (4.7M) could be split with outputs = [ ... "info" ];
```

Reviewed-by: SuperSandro2000 <SuperSandro2000@users.noreply.github.com>
