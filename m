From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Mon, 15 Mar 2021 13:15:04 +0000
Message-ID: <114468.c799409959@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-799409959
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Honestly I have no clue as to why this erroneous behavior, for now I am about to do a PR to introduce the WrapperArgs for Qt again, which should fix #115383.
> > Another point is to take a look at the issues of the project on github, this describes a similar behavior: [nextcloud/desktop#3000](https://github.com/nextcloud/desktop/issues/3000).
> 
> Cool, if you could link the PR in that comment or another or even tag me that'd be great. I'll test it.

Here it is: #116408
