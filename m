From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pillow: freeze at 6.2.2
Date: Mon, 08 Jun 2020 15:38:37 +0000
Message-ID: <89588.c640707600@nixpkgs.nixlore.dev>
In-Reply-To: <89588@nixpkgs.nixlore.dev>
References: <89588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89588#issuecomment-640707600
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh.  Thanks @jonringer!
I should have figured there would be more breakages than `nixpkgs-review` would show.

Moving forward, is it a good idea to write things like `pillow/6` proactively/when bumping major versions? Or just as the need arises?
