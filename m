From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: 1.13.4 -> 1.14.0
Date: Sun, 03 Jan 2021 09:29:15 +0000
Message-ID: <108257.c753590367@nixpkgs.nixlore.dev>
In-Reply-To: <108257@nixpkgs.nixlore.dev>
References: <108257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108257#issuecomment-753590367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Might be better to group your automated replies into one comment for all platforms

I have no idea how to easily to this when the command is run on two machines. I would need to parse the comments and edit one. Sounds a bit tricky.

> and only add a link to an explanation.

I can probably remove some of the explanations when I finalized the readme in the repo.

> Even better would be an optional GitHub actions check like ofBorg's if that's possible.

Github actions are nice if you run Shellcheck over your code but not when you done a gigabyte repo which takes 3 minutes and then build up to a hundred packages. Also the free tier is probably not enough for my usage.
