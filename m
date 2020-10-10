From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sip: do not build tools for non-default sip module
Date: Sat, 10 Oct 2020 07:36:39 +0000
Message-ID: <100050.c706505120@nixpkgs.nixlore.dev>
In-Reply-To: <100050@nixpkgs.nixlore.dev>
References: <100050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100050#issuecomment-706505120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the docs this is how we should build https://www.riverbankcomputing.com/static/Docs/PyQt5/building_with_configure.html. 

However, closing this in favor of the (not yet finished) upgrade in https://github.com/NixOS/nixpkgs/pull/100129.
