From: "mihaimaruseac" <mihaimaruseac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-arango: Add setuptools to propagatedBuildInputs
Date: Tue, 18 Jul 2023 13:45:14 +0000
Message-ID: <242981.c1640258264@nixpkgs.nixlore.dev>
In-Reply-To: <242981@nixpkgs.nixlore.dev>
References: <242981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242981#issuecomment-1640258264
X-GitHub-Login: mihaimaruseac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm; but can you add `pythonImportsCheck` to avoid this happening in the future?

It is already there, on line 131/133
