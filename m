From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shellnoob: init at unstable-2022-03-16
Date: Wed, 10 Aug 2022 17:04:40 +0000
Message-ID: <185454.r1068639328@nixpkgs.nixlore.dev>
In-Reply-To: <185454@nixpkgs.nixlore.dev>
References: <185454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185454#pullrequestreview-1068639328
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.maintainers` is set
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/185454#issuecomment-1210999678)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-185454]$ ./results/shellnoob/bin/snoob 
snoob [--from-INPUT] (input_file_path | - ) [--to-OUTPUT] [output_file_path | - ]
snoob -c (prepend a breakpoint (Warning: only few platforms/OS are supported!)
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
