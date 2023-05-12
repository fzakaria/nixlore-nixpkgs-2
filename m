From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs manual packages miss autoload.
Date: Fri, 12 May 2023 04:07:36 +0000
Message-ID: <229386.c1545077682@nixpkgs.nixlore.dev>
In-Reply-To: <229386@nixpkgs.nixlore.dev>
References: <229386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229386#issuecomment-1545077682
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, there is another question whether manual packages in nixpkgs should generate the autoloaded file by default or not?

Not generating a `name-autoloads.el` file is a bug to me.

> It is not a big deal to me to modify locally.

It would be good if you make a PR.
