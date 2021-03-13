From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ticker: 3.1.9 -> 4.0.3
Date: Sat, 13 Mar 2021 17:03:25 +0000
Message-ID: <116215.r611612729@nixpkgs.nixlore.dev>
In-Reply-To: <116215@nixpkgs.nixlore.dev>
References: <116215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116215#pullrequestreview-611612729
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116215#issuecomment-798631781)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116215]$ ./results/ticker/bin/ticker -v
ticker version v4.0.3
...ew/pr-116215]$ ./results/ticker/bin/ticker -w "IBM, GOOGL"
```

Update looks good to me. UI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
