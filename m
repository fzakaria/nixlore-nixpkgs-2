From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] puppeteer-cli: init
Date: Thu, 07 Sep 2023 16:24:58 +0000
Message-ID: <93321.c1710449798@nixpkgs.nixlore.dev>
In-Reply-To: <93321@nixpkgs.nixlore.dev>
References: <93321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93321#issuecomment-1710449798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't know `mkYarnPackage` also populates `meta` with data from `package.json`. However, `meta.homepage` and `meta.maintainers` are missing.
