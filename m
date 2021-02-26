From: "GrafBlutwurst" <GrafBlutwurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: Fix check
Date: Fri, 26 Feb 2021 17:15:59 +0000
Message-ID: <114474.c786778476@nixpkgs.nixlore.dev>
In-Reply-To: <114474@nixpkgs.nixlore.dev>
References: <114474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114474#issuecomment-786778476
X-GitHub-Login: GrafBlutwurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem so. At least with the shell.nix definition as defined in the bug report it doesn't build at all anymore, independent of if I override the jre or not.

Is there a way to get a better error message so i can provide more information?
