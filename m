From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.croniter: 0.3.36 -> 0.3.37
Date: Sat, 02 Jan 2021 02:55:03 +0000
Message-ID: <108180.c753421682@nixpkgs.nixlore.dev>
In-Reply-To: <108180@nixpkgs.nixlore.dev>
References: <108180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108180#issuecomment-753421682
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108180` [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- apache-airflow (python37Packages.apache-airflow)
- python37Packages.croniter
- python37Packages.privacyidea
- python37Packages.python-miio
- python38Packages.croniter
- python38Packages.privacyidea
- python38Packages.python-miio
- python39Packages.croniter
- python39Packages.privacyidea
- python39Packages.python-miio

Didn't really test all binaries since there are a lot of them (`privacy-idea` alone has 33). But the build works and the update is small enough.
