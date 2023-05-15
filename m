From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.retworkx: remove
Date: Mon, 15 May 2023 08:28:56 +0000
Message-ID: <225812.c1547416430@nixpkgs.nixlore.dev>
In-Reply-To: <225812@nixpkgs.nixlore.dev>
References: <225812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225812#issuecomment-1547416430
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I forgot this package is part of the public interface.

It isn't really but it makes upgrades a lot easier especially when renaming packages.

> Probably this alias should be made to throw an exception after the freeze, because the rustworkx has deprecated the retworkx name

It will be after some time.
