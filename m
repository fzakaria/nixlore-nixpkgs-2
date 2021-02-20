From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xandikos: 0.2.3 -> 0.2.5
Date: Sat, 20 Feb 2021 16:39:09 +0000
Message-ID: <113795.r594766648@nixpkgs.nixlore.dev>
In-Reply-To: <113795@nixpkgs.nixlore.dev>
References: <113795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113795#pullrequestreview-594766648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113795#issuecomment-782711599)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113795]$ ./results/xandikos/bin/xandikos -d .
WARNING:root:default user principal /user/ does not exist. Run xandikos with --autocreate?
INFO:root:Listening on localhost:8080
======== Running on http://localhost:8080 ========
(Press CTRL+C to quit)[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
