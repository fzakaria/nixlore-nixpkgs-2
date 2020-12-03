From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: what's the correct info string for a shell session?
Date: Thu, 03 Dec 2020 00:26:30 +0000
Message-ID: <105186.c737578315@nixpkgs.nixlore.dev>
In-Reply-To: <105186@nixpkgs.nixlore.dev>
References: <105186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105186#issuecomment-737578315
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/github/linguist/blob/master/lib/linguist/languages.yml is what is used by GitHub and it does look like ShellSession is the canonical one for a shell session. `bash session` and `console` are aliases of it.
