From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.packageurl-python: 0.9.6 -> 0.9.7
Date: Tue, 08 Feb 2022 19:40:04 +0000
Message-ID: <158595.r876561363@nixpkgs.nixlore.dev>
In-Reply-To: <158595@nixpkgs.nixlore.dev>
References: <158595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158595#pullrequestreview-876561363
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/158595

1 package failed to build:
python310Packages.scancode-toolkit

12 packages built:
appthreat-depscan checkov cyclonedx-python python310Packages.appthreat-vulnerability-db python310Packages.cyclonedx-python-lib python310Packages.packageurl-python python310Packages.tern python39Packages.appthreat-vulnerability-db python39Packages.cyclonedx-python-lib python39Packages.packageurl-python python39Packages.scancode-toolkit python39Packages.tern
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
