From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckan 1.16.1 -> 1.29.2
Date: Thu, 07 Jan 2021 13:46:40 +0000
Message-ID: <95372.c756126018@nixpkgs.nixlore.dev>
In-Reply-To: <95372@nixpkgs.nixlore.dev>
References: <95372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95372#issuecomment-756126018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had some time to re-review my own request. As of CKAN 1.29.2, it uses [Cake](https://cakebuild.net/) to build. As I can't find anything about this in nixpkgs or the documentation, I guess it has to be set up first. Not really worth the hassle if you ask me considering there is a fine EXE in the releases that definitely works fine.
> How shall we continue?

we can use that and patch it if you prefer. The C# support in nix is not that great at this point tbh.
