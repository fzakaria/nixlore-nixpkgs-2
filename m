From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.google-cloud-logging: 2.0.2 -> 2.1.1
Date: Fri, 15 Jan 2021 21:19:57 +0000
Message-ID: <109470.r569625319@nixpkgs.nixlore.dev>
In-Reply-To: <109470@nixpkgs.nixlore.dev>
References: <109470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109470#pullrequestreview-569625319
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

causes regression, we should wait for upstream to fix affected package

```
https://github.com/NixOS/nixpkgs/pull/109470

1 package marked as broken and skipped:
python39Packages.google-cloud-error-reporting

2 packages failed to build:
python37Packages.google-cloud-error-reporting python38Packages.google-cloud-error-reporting

3 packages built:
python37Packages.google-cloud-logging python38Packages.google-cloud-logging python39Packages.google-cloud-logging
```
