From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.setuptools-rust: cleanup, add pythonImportsCheck
Date: Thu, 04 Mar 2021 07:07:11 +0000
Message-ID: <115009.c790375828@nixpkgs.nixlore.dev>
In-Reply-To: <115009@nixpkgs.nixlore.dev>
References: <115009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115009#issuecomment-790375828
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke the build of multiple dependencies of pandoc:

How? Does any part of the Haskell or pandoc ecosystems rely indirectly on setuptools-rust?
