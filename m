From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium,ungoogled-chromium: 117.0.5938.92 -> 117.0.5938.132
Date: Fri, 29 Sep 2023 12:38:48 +0000
Message-ID: <257886.r1650697416@nixpkgs.nixlore.dev>
In-Reply-To: <257886@nixpkgs.nixlore.dev>
References: <257886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257886#pullrequestreview-1650697416
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 257886` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sharedown

  13 packages built:

- fast-cli
- google-chrome
- mermaid-filter
- netflix
- playwright-test
- puppeteer-cli
- python310Packages.pytest-playwright
- python310Packages.pytest-playwright.dist
- python311Packages.pytest-playwright
- python311Packages.pytest-playwright.dist
- sitespeed-io
- vhs
- wayback

---

`sharedown` not building is unrelated to this bump.
See https://hydra.nixos.org/build/236450656

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
