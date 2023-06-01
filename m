From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] takethetime: fetch from PyPI and disable checks
Date: Thu, 01 Jun 2023 11:32:24 +0000
Message-ID: <233694.rc1213013872@nixpkgs.nixlore.dev>
In-Reply-To: <233694.rc1205942792@nixpkgs.nixlore.dev>
References: <233694@nixpkgs.nixlore.dev> <233694.rc1205942792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233694#discussion_r1213013872
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/takethetime/default.nix b/pkgs/development/python-modules/takethetime/default.nix
> @@ -25,13 +25,6 @@ buildPythonPackage {

Sure, if there are no other tests. I don't think there is any advantage to fetch from pypi.
