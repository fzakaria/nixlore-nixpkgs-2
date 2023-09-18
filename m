From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 03:15:25 +0000
Message-ID: <255738.c1722699472@nixpkgs.nixlore.dev>
In-Reply-To: <255738@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#issuecomment-1722699472
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this intended to be imported as a library as well? If not, adding it to the top level instead of python-module is a good idea. You can add this file in pkgs/by-name/.

How can I build it? Should I drop the `buildPythonPackage`?
