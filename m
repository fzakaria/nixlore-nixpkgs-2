From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mapnik: fix build
Date: Mon, 15 Nov 2021 00:24:37 +0000
Message-ID: <146050.c968400937@nixpkgs.nixlore.dev>
In-Reply-To: <146050@nixpkgs.nixlore.dev>
References: <146050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146050#issuecomment-968400937
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably lead to problems if you use both python-mapnik and pyproj.
