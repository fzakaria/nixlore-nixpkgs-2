From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metabigor: 1.9 -> 1.10
Date: Thu, 23 Sep 2021 07:46:52 +0000
Message-ID: <139079.r761686596@nixpkgs.nixlore.dev>
In-Reply-To: <139079@nixpkgs.nixlore.dev>
References: <139079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139079#pullrequestreview-761686596
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/139079#issuecomment-925572213)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-139079]$ ./results/metabigor/bin/metabigor 
Usage:
  metabigor [command]

Available Commands:
  cert        Certificates search
  cve         CVE or Advisory Search
[...]
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
