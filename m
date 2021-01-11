From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudscraper: init at 1.2.52
Date: Mon, 11 Jan 2021 16:14:16 +0000
Message-ID: <107796.c758058834@nixpkgs.nixlore.dev>
In-Reply-To: <107796@nixpkgs.nixlore.dev>
References: <107796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107796#issuecomment-758058834
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please change the title and commit message to `python3Packages.cloudscraper: init at 1.2.50`

Done (updated to 1.2.52).

Package builds on Python 3.7, 3.8, and 3.9, and PyPy 3. On Python 3.6, the dependency `cffi` is broken on master.
