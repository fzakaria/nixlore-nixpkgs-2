From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] air: init at 1.15.1
Date: Thu, 25 Feb 2021 12:27:57 +0000
Message-ID: <114201.r598510180@nixpkgs.nixlore.dev>
In-Reply-To: <114201@nixpkgs.nixlore.dev>
References: <114201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114201#pullrequestreview-598510180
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
- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114201#issuecomment-785858000)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114201-1]$ ./results/air/bin/air -c test

  __    _   ___  
 / /\  | | | |_) 
/_/--\ |_| |_| \_  // live reload for Go apps, with Go 

2021/02/25 13:27:08 open test: no such file or directory
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
