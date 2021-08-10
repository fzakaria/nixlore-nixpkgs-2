From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findomain: 4.3.0 -> 5.0.0
Date: Tue, 10 Aug 2021 16:18:01 +0000
Message-ID: <133387.r726588507@nixpkgs.nixlore.dev>
In-Reply-To: <133387@nixpkgs.nixlore.dev>
References: <133387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133387#pullrequestreview-726588507
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
1 package built:
findomain
```

```bash
...ew/pr-133387]$ ./results/findomain/bin/findomain -t nixos.org

Target ==> nixos.org

Searching in the CertSpotter API... 🔍
[...]
www-test.nixos.org
cache.ngi0.nixos.org
cache.nixos.org
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
