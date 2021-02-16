From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gifski: 1.3.3 -> 1.4.0
Date: Tue, 16 Feb 2021 11:38:52 +0000
Message-ID: <113266.r591141783@nixpkgs.nixlore.dev>
In-Reply-To: <113266@nixpkgs.nixlore.dev>
References: <113266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113266#pullrequestreview-591141783
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113266#issuecomment-779780656)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-113266]$ ./results/gifski/bin/gifski -h
gifski 1.4.0
https://gif.ski by Kornel Lesiński

USAGE:
    gifski [OPTIONS] <FILE>... --output <a.gif>
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
