From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposing another implementation of lisp-modules
Date: Thu, 20 Jan 2022 11:24:42 +0000
Message-ID: <155851.c1017400195@nixpkgs.nixlore.dev>
In-Reply-To: <155851@nixpkgs.nixlore.dev>
References: <155851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155851#issuecomment-1017400195
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying manually the generated definitions for anything that depends on them sounds pretty bad (in the context of Nyxt being packaged like a non-Quicklisp package that depends on large amounts of whatever)…

Is compilation supposed to happen for all the stuff in withPackages at once?
