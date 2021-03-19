From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grype: 0.7.0 -> 0.8.0
Date: Fri, 19 Mar 2021 18:15:09 +0000
Message-ID: <116933.r616679016@nixpkgs.nixlore.dev>
In-Reply-To: <116933@nixpkgs.nixlore.dev>
References: <116933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116933#pullrequestreview-616679016
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116933#issuecomment-803016233)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116933]$ ./results/grype/bin/grype db update
Vulnerability database updated!
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
