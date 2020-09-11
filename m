From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] mariadb-connector-c: multiple outputs
Date: Fri, 11 Sep 2020 10:28:18 +0000
Message-ID: <97672.c691015401@nixpkgs.nixlore.dev>
In-Reply-To: <97672@nixpkgs.nixlore.dev>
References: <97672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97672#issuecomment-691015401
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needing add this patch - #71860 ? Also reduces closure size, but need to be checked other packages.

No, that patch won't have any practical effect with multiple outputs enabled.
