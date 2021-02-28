From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbera: 1.6.4 -> 1.7.0
Date: Sun, 28 Feb 2021 13:47:33 +0000
Message-ID: <114655.r600261044@nixpkgs.nixlore.dev>
In-Reply-To: <114655@nixpkgs.nixlore.dev>
References: <114655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114655#pullrequestreview-600261044
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/114655#issuecomment-787454497)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-114655]$ ./results/gerbera/bin/gerbera
2021-02-28 14:46:41   info: Gerbera UPnP Server 1.7.0 - http://gerbera.io/
2021-02-28 14:46:41   info: Copyright 2016-2021 Gerbera Contributors.
2021-02-28 14:46:41   info: Gerbera is free software, covered by the GNU General Public License version 2
2021-02-28 14:46:41  error: 
The server configuration file could not be found:
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
