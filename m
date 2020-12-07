From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper has missing libraries
Date: Mon, 07 Dec 2020 06:39:19 +0000
Message-ID: <105961.c739704318@nixpkgs.nixlore.dev>
In-Reply-To: <105961@nixpkgs.nixlore.dev>
References: <105961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105961#issuecomment-739704318
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm that node-pty error may be a nice module that isn't patched correctly?

The gtk warning seems like it may not be a problem.

But in any case, hyper doesn't work for me, so for me those libraries are required. Odd that it works for you, do you have a LD_LIBRARY_PATH set?
