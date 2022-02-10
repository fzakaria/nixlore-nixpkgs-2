From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-toml: 0.10.3 -> 0.10.4
Date: Thu, 10 Feb 2022 23:34:40 +0000
Message-ID: <159077.r879646271@nixpkgs.nixlore.dev>
In-Reply-To: <159077@nixpkgs.nixlore.dev>
References: <159077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159077#pullrequestreview-879646271
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/159077

1 package failed to build:
checkov

4 packages built:
python310Packages.cyclonedx-python-lib python310Packages.types-toml python39Packages.cyclonedx-python-lib python39Packages.types-toml
```

I'll fix checkov in another PR

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
