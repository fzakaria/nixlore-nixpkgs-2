From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.unidiff: 0.7.0 -> 0.7.1
Date: Mon, 31 Jan 2022 16:02:02 +0000
Message-ID: <157152.r868068165@nixpkgs.nixlore.dev>
In-Reply-To: <157152@nixpkgs.nixlore.dev>
References: <157152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157152#pullrequestreview-868068165
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regressions with buildbot

```
https://github.com/NixOS/nixpkgs/pull/157152

6 packages failed to build:
buildbot buildbot-full buildbot-ui python310Packages.buildbot python310Packages.buildbot-full python310Packages.buildbot-ui

6 packages built:
checkov detect-secrets python310Packages.detect-secrets python310Packages.unidiff python39Packages.unidiff sourcehut.hgsrht
```
