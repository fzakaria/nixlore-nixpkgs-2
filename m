From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: fix distutils patch for 1.19.0
Date: Sat, 11 Jul 2020 23:00:57 +0000
Message-ID: <92112.c657143574@nixpkgs.nixlore.dev>
In-Reply-To: <92112@nixpkgs.nixlore.dev>
References: <92112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92112#issuecomment-657143574
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for bringing this up. I assumed that the old numpy version would be in a separate expression, like we have for `python2Packages.matplotlib`. #92968 should address this.
