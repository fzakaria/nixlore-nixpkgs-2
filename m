From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golint: 20181026 -> 20201208
Date: Tue, 02 Mar 2021 07:50:56 +0000
Message-ID: <114807.r601512769@nixpkgs.nixlore.dev>
In-Reply-To: <114807@nixpkgs.nixlore.dev>
References: <114807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114807#pullrequestreview-601512769
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114807#issuecomment-788696418)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...
ew/pr-114807]$ ./results/golint/bin/golint -h
Usage of ./results/golint/bin/golint:
        golint [flags] # runs on package in current directory
        golint [flags] [packages]
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
