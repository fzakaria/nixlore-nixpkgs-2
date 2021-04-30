From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rich: make `ipywidgets` dependency optional
Date: Fri, 30 Apr 2021 17:48:57 +0000
Message-ID: <121243.c830258553@nixpkgs.nixlore.dev>
In-Reply-To: <121243@nixpkgs.nixlore.dev>
References: <121243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121243#issuecomment-830258553
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope doesn't look like there is, yeah, I'd be all for removing it.

Now we get to find out which downstream packages break because they were implicitly depending on its inclusion here ;)
