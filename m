From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update all skaware packages (s6, s6-rc, execline etc)
Date: Fri, 22 Jan 2021 16:50:40 +0000
Message-ID: <110381.c765547191@nixpkgs.nixlore.dev>
In-Reply-To: <110381@nixpkgs.nixlore.dev>
References: <110381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110381#issuecomment-765547191
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have patched `fdtools` to make it compile against the latest `skalibs`. Some preliminary tests show that the package works.

The upstream maintainer does not seem to offer a newer version, so maybe we can submit the patch.

@Profpatsch I'm not a `fdtools` user and I have noticed that you are the maintainer. Let me know if there are any objections in getting this pull request integrated.
