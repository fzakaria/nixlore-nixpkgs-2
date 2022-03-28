From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: fix mips64 abi detection when not cross compiling
Date: Mon, 28 Mar 2022 18:50:37 +0000
Message-ID: <165746.c1081016886@nixpkgs.nixlore.dev>
In-Reply-To: <165746@nixpkgs.nixlore.dev>
References: <165746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165746#issuecomment-1081016886
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Acutally you don't need to change anything. Just amending without any changes generates a new hash and that is the only thing we need.

Oh right, because of the commit date.  Thanks, I hadn't thought of that.

> LGTM but I would like another person to take a look.

Cool; since you know the community better than I do could you suggest somebody to ping?  The package lists @cstrahan as maintainer, so I guess that person is a good start.

Is there some way for me to add people to the "reviews requested from" list?   Or do I need superGithubPowers to do that?
