From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.flask: Move optional deps to passthru
Date: Fri, 20 Jan 2023 14:21:46 +0000
Message-ID: <211205.c1398461747@nixpkgs.nixlore.dev>
In-Reply-To: <211205@nixpkgs.nixlore.dev>
References: <211205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211205#issuecomment-1398461747
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably another case for python-updates, since we don't know which packages rely on these extras that were up until now provided by default.
