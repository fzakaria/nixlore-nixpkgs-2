From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] operator-sdk: 1.4.0 -> 1.4.1
Date: Mon, 15 Feb 2021 12:56:50 +0000
Message-ID: <113183.r590452195@nixpkgs.nixlore.dev>
In-Reply-To: <113183@nixpkgs.nixlore.dev>
References: <113183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113183#pullrequestreview-590452195
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113183#issuecomment-779206067)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113183]$ ./results/operator-sdk/bin/operator-sdk
Development kit for building Kubernetes extensions and tools.

Provides libraries and tools to create new projects, APIs and controllers.
Includes tools for packaging artifacts into an installer container.

Typical project lifecycle:

- initialize a project:
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
