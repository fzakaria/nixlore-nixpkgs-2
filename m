From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sbcl: 2.2.9 -> 2.2.10
Date: Sun, 13 Nov 2022 17:36:44 +0000
Message-ID: <200994.c1312782961@nixpkgs.nixlore.dev>
In-Reply-To: <200994@nixpkgs.nixlore.dev>
References: <200994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200994#issuecomment-1312782961
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently it's fixed in master: https://bugs.launchpad.net/sbcl/+bug/1995224

https://github.com/sbcl/sbcl/blob/master/contrib/make-contrib.lisp#L122

I'll add a patch entry for 2.2.10.
