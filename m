From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireplumber: does not generate docs deterministically
Date: Sat, 28 Oct 2023 13:11:04 +0000
Message-ID: <230288.c1783806336@nixpkgs.nixlore.dev>
In-Reply-To: <230288@nixpkgs.nixlore.dev>
References: <230288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230288#issuecomment-1783806336
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it has been fixed the 16th of September, here: https://github.com/sphinx-doc/sphinx/pull/11665

I guess we need to wait for the next version of Sphinx before revisiting this issue, the latest version is 7.2.6 released the 14th of September.
