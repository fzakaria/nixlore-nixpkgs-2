From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch broken on latest unstable
Date: Tue, 12 Jan 2021 14:23:43 +0000
Message-ID: <109092.c758689440@nixpkgs.nixlore.dev>
In-Reply-To: <109092@nixpkgs.nixlore.dev>
References: <109092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109092#issuecomment-758689440
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which CPU are you compiling on? We've found an issue that seems to occur only on an EPYC machine, and under very specific circumstances, so I wonder if this is the same issue.
