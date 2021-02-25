From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 8.6.7 -> 8.6.8
Date: Thu, 25 Feb 2021 19:58:21 +0000
Message-ID: <114328.r598949163@nixpkgs.nixlore.dev>
In-Reply-To: <114328@nixpkgs.nixlore.dev>
References: <114328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114328#pullrequestreview-598949163
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114328#issuecomment-786161761)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114328]$ ./results/croc/bin/croc -v
croc version v8.6.8-92ab62d
...ew/pr-114328]$ ./results/croc/bin/croc
Enter receive code: 12345
securing channel...2021/02/25 20:57:51 room not ready
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
