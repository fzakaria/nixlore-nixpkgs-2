From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint: fix build on darwin
Date: Fri, 19 Mar 2021 09:08:28 +0000
Message-ID: <116814.c802672444@nixpkgs.nixlore.dev>
In-Reply-To: <116814@nixpkgs.nixlore.dev>
References: <116814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116814#issuecomment-802672444
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabledTestPaths is a [] not a string.
