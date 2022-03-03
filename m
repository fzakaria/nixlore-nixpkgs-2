From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeline: 2.4.0 -> 2.6.0, fix build
Date: Thu, 03 Mar 2022 14:54:07 +0000
Message-ID: <162503.c1058122248@nixpkgs.nixlore.dev>
In-Reply-To: <162503@nixpkgs.nixlore.dev>
References: <162503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162503#issuecomment-1058122248
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation with wxPython is a total mess. Maybe that's related.

https://github.com/NixOS/nixpkgs/pull/135607
https://github.com/NixOS/nixpkgs/issues/90654

Also see http://thetimelineproj.sourceforge.net/changelog.html#version-2-6-0

> Dependencies:
> 
> Removed dependency on Pillow/PIL since it is no longer used.
> Removed dependency on pysvg since it is no longer used.
