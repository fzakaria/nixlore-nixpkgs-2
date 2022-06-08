From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonImportsCheck fails to detect missing runtime setuptools dependency
Date: Wed, 08 Jun 2022 17:57:42 +0000
Message-ID: <133032.c1150223673@nixpkgs.nixlore.dev>
In-Reply-To: <133032@nixpkgs.nixlore.dev>
References: <133032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133032#issuecomment-1150223673
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is extra confusing because https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck explicitly states 

"This can also be useful in verifying that the package doesn't assume commonly present packages (e.g. `setuptools`)"
