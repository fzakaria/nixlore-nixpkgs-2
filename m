From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add ucrt64 mingw toolchain.
Date: Fri, 08 Sep 2023 06:30:41 +0000
Message-ID: <253939.c1711147023@nixpkgs.nixlore.dev>
In-Reply-To: <253939@nixpkgs.nixlore.dev>
References: <253939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253939#issuecomment-1711147023
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you make the first commit switch all those conditionals to `isMinGW` so we don't need to enumerate both libcs, and then the second commit actually add ucrt?

Done.
