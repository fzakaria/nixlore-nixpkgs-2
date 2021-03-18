From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: 2.6 -> 2.7
Date: Thu, 18 Mar 2021 17:16:21 +0000
Message-ID: <115541.r615668805@nixpkgs.nixlore.dev>
In-Reply-To: <115541@nixpkgs.nixlore.dev>
References: <115541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115541#pullrequestreview-615668805
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/115541#issuecomment-802136591)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-115541]$ sudo ./results/rspamd/bin/rspamd -h
Usage:
  rspamd [OPTION…] - run rspamd daemon

Summary:
  Rspamd daemon version 2.7
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
