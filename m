From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Fri, 09 Apr 2021 19:37:55 +0000
Message-ID: <107241.c816924379@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-816924379
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Git bisect tells me 0de6275003170cb82e5f9a3bdfb649ff22b8b12a is the first bad commit. I'll try to find a fix.

CC @pikajude
