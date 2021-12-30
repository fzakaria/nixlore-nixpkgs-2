From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.formbox: init at 0.1.0
Date: Thu, 30 Dec 2021 08:47:22 +0000
Message-ID: <152589.r841771774@nixpkgs.nixlore.dev>
In-Reply-To: <152589@nixpkgs.nixlore.dev>
References: <152589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152589#pullrequestreview-841771774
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
- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/152589#issuecomment-1002927129)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-152589/results/python38Packages.formbox/bin]$ ./formbox 
usage: formbox [-h] mbox id template
formbox: error: the following arguments are required: mbox, id, template
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
