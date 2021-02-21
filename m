From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] operator-sdk: 1.4.1 -> 1.4.2
Date: Sun, 21 Feb 2021 09:02:34 +0000
Message-ID: <113859.r594820733@nixpkgs.nixlore.dev>
In-Reply-To: <113859@nixpkgs.nixlore.dev>
References: <113859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113859#pullrequestreview-594820733
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/113859#issuecomment-782823211)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113859]$ ./results/operator-sdk/bin/operator-sdk -h
Development kit for building Kubernetes extensions and tools.

Provides libraries and tools to create new projects, APIs and controllers.
Includes tools for packaging artifacts into an installer container.
[...]     
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
