From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Add note about how to commit new maintainers-list.nix entry
Date: Sat, 02 Sep 2023 19:45:44 +0000
Message-ID: <248013.c1703922063@nixpkgs.nixlore.dev>
In-Reply-To: <248013@nixpkgs.nixlore.dev>
References: <248013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248013#issuecomment-1703922063
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@VuiMuich I'd rather not have it be duplicated. It makes it harder to know which part should be updated, or if you don't know about both parts they could get outdated. I think it's better to improve the linking between the sections.

> I agree, that it would be a better fit in the "How to create pull requests" section, probably as part of bullet 4.

Step 4 links to the commit conventions [here](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions), where there's already information about the commit message formatting, it should be added there :)
