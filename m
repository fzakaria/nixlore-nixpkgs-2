From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwid: disable tests for pythons < 3
Date: Mon, 24 Aug 2020 20:11:06 +0000
Message-ID: <95339.c679340805@nixpkgs.nixlore.dev>
In-Reply-To: <95339@nixpkgs.nixlore.dev>
References: <95339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95339#issuecomment-679340805
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 24/08/2020 17:58, Jon wrote:
> From my template:
> 
> If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.


Interesting, thanks! I guess this proves I didn't look much into this :'D
