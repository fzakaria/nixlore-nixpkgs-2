From: "natto1784" <natto1784@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vortex: init at 1.6.14
Date: Fri, 02 Dec 2022 13:32:48 +0000
Message-ID: <203404.c1335240694@nixpkgs.nixlore.dev>
In-Reply-To: <203404@nixpkgs.nixlore.dev>
References: <203404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203404#issuecomment-1335240694
X-GitHub-Login: natto1784
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build is not triggered here because you did not add it to the all-packages.nix. As i said in the issue thread, it would not build even after that. Besides, there are issues with the code styling as well. Let's wait till all the "fixes" are merged in the source before adding multiple patches as well.
