From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pg8000: 1.24.0 -> 1.24.1
Date: Fri, 04 Mar 2022 17:45:00 +0000
Message-ID: <162591.r900529734@nixpkgs.nixlore.dev>
In-Reply-To: <162591@nixpkgs.nixlore.dev>
References: <162591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162591#pullrequestreview-900529734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/162591

1 package failed to build:
python310Packages.testing-postgresql

5 packages built:
datadog-agent datadog-process-agent python310Packages.pg8000 python39Packages.pg8000 python39Packages.testing-postgresql
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
