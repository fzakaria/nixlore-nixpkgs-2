From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaniko: restrict platform to linux
Date: Thu, 23 Feb 2023 14:45:14 +0000
Message-ID: <217850.c1441914312@nixpkgs.nixlore.dev>
In-Reply-To: <217850@nixpkgs.nixlore.dev>
References: <217850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217850#issuecomment-1441914312
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM

Thanks for the review and clarifying:

> Is it also worth mentioning that kaniko is not meant to be ran as-is on the host & should really be ran within a container?
> https://github.com/GoogleContainerTools/kaniko#running-kaniko

I've packaged on [request](https://github.com/NixOS/nixpkgs/issues/216542#issue-1586666182), and requested feedback but no answer.

> Also happy to maintain this with you if you'd like

Appreciated. :-)
