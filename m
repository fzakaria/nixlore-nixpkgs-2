From: "PoyaRat" <PoyaRat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use the GitHub Copilot plugin in Rider
Date: Tue, 03 Dec 2024 13:12:48 +0000
Message-ID: <223399.c2514524562@nixpkgs.nixlore.dev>
In-Reply-To: <223399@nixpkgs.nixlore.dev>
References: <223399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223399#issuecomment-2514524562
X-GitHub-Login: PoyaRat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure if something else changed. But after moving to unstable at installing nodejs_22 i can now use copilot in rider.
> 
> This fixed my issue as well.

This fixed it for me as well. Installed node 22 and it worked. Reverted back to older version as well, didnt work again so probably something there in the newer version of node that makes it work.
