From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: 2.20.1 -> 2.21
Date: Thu, 01 Oct 2020 16:49:18 +0000
Message-ID: <98471.c702263910@nixpkgs.nixlore.dev>
In-Reply-To: <98471@nixpkgs.nixlore.dev>
References: <98471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98471#issuecomment-702263910
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir I couldn't find evidence for upstream issues with 2.21 and Darwin :/. Are you using actively this newsboat? If yes, maybe we should get help from upstream. If not, I think I'll mark it as broken for Darwin, if we won't find solution. I could also use some help with 2 TODOs in the current expression regarding seemingly old / not currently needed Darwin workarounds. Current version of the PR is marking it as broken, with an added comment for a Darwin specific thing.
