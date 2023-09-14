From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to boot using builds made in the last week or so
Date: Thu, 14 Sep 2023 12:30:10 +0000
Message-ID: <255053.c1719357512@nixpkgs.nixlore.dev>
In-Reply-To: <255053@nixpkgs.nixlore.dev>
References: <255053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255053#issuecomment-1719357512
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is a duplicate of https://github.com/NixOS/nixpkgs/issues/253418 because it's the same computer as mine. Try reverting your kernel to one of the working versions listed on there :) we should possibly do what opensuse did and revert the bad commit in a patch (as linked on bugzilla).
