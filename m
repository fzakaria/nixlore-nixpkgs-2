From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wuzz: 0.2.0 -> 0.5.0
Date: Sun, 20 Feb 2022 11:12:22 +0000
Message-ID: <160780.r888021149@nixpkgs.nixlore.dev>
In-Reply-To: <160780@nixpkgs.nixlore.dev>
References: <160780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160780#pullrequestreview-888021149
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```bash
...ew/pr-160780]$ ./results/wuzz/bin/wuzz -h
wuzz - Interactive cli tool for HTTP inspection

Usage: wuzz [-H|--header HEADER]... [-d|--data|--data-binary DATA] [-X|--request METHOD] [-t|--timeout MSECS] [URL]
[...]
```

Change looks good to me. TUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
