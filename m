From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lualatex cannot find Fira Code
Date: Fri, 09 Apr 2021 11:15:23 +0000
Message-ID: <118891.c816610421@nixpkgs.nixlore.dev>
In-Reply-To: <118891@nixpkgs.nixlore.dev>
References: <118891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118891#issuecomment-816610421
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that `\setmonofont{Fira Code-VF}` also works. I think this is actually an issue with the `fira-code` package.
cc @rycee
