From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: smartgithg
Date: Fri, 04 Apr 2025 09:11:42 +0000
Message-ID: <225278.c2778029688@nixpkgs.nixlore.dev>
In-Reply-To: <225278@nixpkgs.nixlore.dev>
References: <225278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225278#issuecomment-2778029688
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: we usually move older versions to the "archive" directory.

@tmssngr, thank you for clarification!
But the file will only be moved there when a new version is pushed by Syntevo, right? So the current nix package would still be broken when that happens...
