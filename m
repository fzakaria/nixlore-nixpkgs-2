From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A list of packages that grep for "python2"
Date: Tue, 07 Dec 2021 16:29:49 +0000
Message-ID: <148779.c988084622@nixpkgs.nixlore.dev>
In-Reply-To: <148779@nixpkgs.nixlore.dev>
References: <148779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148779#issuecomment-988084622
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a PR to remove syncserver that never got merged because I don't have merge rights (https://github.com/NixOS/nixpkgs/pull/74725). It's incompatible with the package version in nixpkgs and upstream has moved to an incomplete rust rewrite, so it still makes sense to remove it
