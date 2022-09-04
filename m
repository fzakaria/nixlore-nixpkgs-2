From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.remi: init at 2022.7.27
Date: Sun, 04 Sep 2022 21:47:12 +0000
Message-ID: <188518.c1236420875@nixpkgs.nixlore.dev>
In-Reply-To: <188518@nixpkgs.nixlore.dev>
References: <188518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188518#issuecomment-1236420875
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes with this force push:

* fetches sources from github instead of pypi
* removed depencency on setuptools-scm
* enabled tests
* patch lots of broken imports
