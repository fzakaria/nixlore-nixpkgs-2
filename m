From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pythonRelaxDepsHook` fails to find the appropriate wheel file
Date: Fri, 28 Oct 2022 20:46:17 +0000
Message-ID: <198342.c1295449114@nixpkgs.nixlore.dev>
In-Reply-To: <198342@nixpkgs.nixlore.dev>
References: <198342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198342#issuecomment-1295449114
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this is an interesting use case nonetheless. Now I am thinking what would happen if we simply blindly run the script for all wheels in the directory.

Yeah this seems like a pretty straightforward fix!
