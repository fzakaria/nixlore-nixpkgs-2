From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] androidStudioPackages.beta: 4.0.0.16 -> 4.1.0.14
Date: Tue, 21 Jul 2020 10:33:14 +0000
Message-ID: <93558.r452324246@nixpkgs.nixlore.dev>
In-Reply-To: <93558@nixpkgs.nixlore.dev>
References: <93558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93558#pullrequestreview-452324246
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The second commit message should use the attribute name instead of `pname` i.e.: `androidStudioPackages.beta: 4.0.0.16 -> 4.1.0.14`. Seems like our documentation is misleading here.

**Edit**: And for the first commit `maintainers: add galagora` looks way more common from the Git history.

The rest LGTM.
