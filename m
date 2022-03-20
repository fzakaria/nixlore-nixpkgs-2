From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.elementpath: 2.4.0 -> 2.5.0
Date: Sun, 20 Mar 2022 19:11:14 +0000
Message-ID: <162855.r915140324@nixpkgs.nixlore.dev>
In-Reply-To: <162855@nixpkgs.nixlore.dev>
References: <162855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162855#pullrequestreview-915140324
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/162855

1 package failed to build:
python310Packages.fints

14 packages built:
banking cyclonedx-python matrix-synapse matrix-synapse-plugins.matrix-synapse-mjolnir-antispam matrix-synapse-plugins.matrix-synapse-shared-secret-auth python310Packages.elementpath python310Packages.pysaml2 python310Packages.sepaxml python310Packages.xmlschema python39Packages.elementpath python39Packages.fints python39Packages.pysaml2 python39Packages.sepaxml python39Packages.xmlschema
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
