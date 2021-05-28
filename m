From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gummi: 0.8.1 -> 0.8.2
Date: Fri, 28 May 2021 09:24:07 +0000
Message-ID: <124462.r671106836@nixpkgs.nixlore.dev>
In-Reply-To: <124462@nixpkgs.nixlore.dev>
References: <124462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124462#pullrequestreview-671106836
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/124462#issuecomment-850281465)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-124462]$ ./results/gummi/bin/gummi 
[Info] Gummi version: 0.8.2
[Warning] Template directory does not exist, creating..
[Warning] Unable to load config, resetting defaults
[...]       
```

Change looks good to me. GUI works.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
