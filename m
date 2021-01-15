From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.google-cloud-logging: 2.0.2 -> 2.1.1
Date: Fri, 15 Jan 2021 22:04:44 +0000
Message-ID: <109470.c761222656@nixpkgs.nixlore.dev>
In-Reply-To: <109470@nixpkgs.nixlore.dev>
References: <109470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109470#issuecomment-761222656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109470` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.google-cloud-error-reporting

  2 packages failed to build and are new build failures:

- python37Packages.google-cloud-error-reporting: log https://termbin.com/fu0g <https://termbin.com/fu0g>
- python38Packages.google-cloud-error-reporting: log https://termbin.com/9nb5 <https://termbin.com/9nb5>

3 packages built:

- python37Packages.google-cloud-logging
- python38Packages.google-cloud-logging
- python39Packages.google-cloud-logging
