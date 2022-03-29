From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.click: 8.0.4 -> 8.1.0
Date: Tue, 29 Mar 2022 19:21:58 +0000
Message-ID: <166261.c1082285644@nixpkgs.nixlore.dev>
In-Reply-To: <166261@nixpkgs.nixlore.dev>
References: <166261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166261#issuecomment-1082285644
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please let's do this via another python-updates run. The black regression is fixed in the version on staging and typer will need a patch. There are probably others.

Also click is already on 8.0.4 on staging.
