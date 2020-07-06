From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.msal: 1.3.0 -> 1.4.1
Date: Mon, 06 Jul 2020 16:46:58 +0000
Message-ID: <92445.r443245648@nixpkgs.nixlore.dev>
In-Reply-To: <92445@nixpkgs.nixlore.dev>
References: <92445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92445#pullrequestreview-443245648
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

some regressions:
```
https://github.com/NixOS/nixpkgs/pull/92445
2 packages failed to build:
python27Packages.msal-extensions python37Packages.azure-identity

5 packages built:
python27Packages.msal python37Packages.msal python37Packages.msal-extensions python38Packages.msal python38Packages.msal-extensions
```
