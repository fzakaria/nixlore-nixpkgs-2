From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf2odt: use resholvePackage
Date: Mon, 28 Feb 2022 07:47:03 +0000
Message-ID: <158296.c1053977622@nixpkgs.nixlore.dev>
In-Reply-To: <158296@nixpkgs.nixlore.dev>
References: <158296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158296#issuecomment-1053977622
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On a related note, I tried it out for some software that hasn't been upstreamed and it immediately caught a few missing dependencies that weren't detected because they were picked up from the global environment, so I'm *all in* for this. 1000 internet points from me to you.
