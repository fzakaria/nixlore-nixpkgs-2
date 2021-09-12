From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csvs-to-sqlite: linking `click` version `7` explicitly to pass build
Date: Sun, 12 Sep 2021 01:25:40 +0000
Message-ID: <137442.c917524997@nixpkgs.nixlore.dev>
In-Reply-To: <137442@nixpkgs.nixlore.dev>
References: <137442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137442#issuecomment-917524997
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the package from `pythonPackages` and added an override in `all-packages`. Maybe you can have another look.
