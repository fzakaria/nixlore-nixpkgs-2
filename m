From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.censys: 1.1.0 -> 1.1.1
Date: Sat, 27 Feb 2021 08:35:58 +0000
Message-ID: <114541.r600119108@nixpkgs.nixlore.dev>
In-Reply-To: <114541@nixpkgs.nixlore.dev>
References: <114541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114541#pullrequestreview-600119108
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114541#issuecomment-787035582)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114541]$ ./results/python38Packages.censys/bin/censys config
Censys API ID: 2b53f53d-0000-1111-2222-810fbe51eef3
Censys API Secret: De2cmi1o8MWWjPNXAAZBAkiua7BEPtge

Successfully authenticated for fabian@12345.com
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
