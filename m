From: "NelsonJeppesen" <NelsonJeppesen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glooctl: 1.12.37 -> 1.13.1
Date: Fri, 06 Jan 2023 20:21:49 +0000
Message-ID: <207740.r1239353626@nixpkgs.nixlore.dev>
In-Reply-To: <207740@nixpkgs.nixlore.dev>
References: <207740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207740#pullrequestreview-1239353626
X-GitHub-Login: NelsonJeppesen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good

```
glooctl check
----------
glooctl binary version (1.13.1) differs from server components (v1.12.35) by at least a minor version.
Consider running:
glooctl upgrade --release=v1.12.35
----------

Checking deployments... OK
Checking pods... OK
Checking upstreams...
...
```

Reviewed-by: NelsonJeppesen <NelsonJeppesen@users.noreply.github.com>
