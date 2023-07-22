From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 21:23:13 +0000
Message-ID: <244866.c1646674073@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646674073
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilylange would you be willing to elaborate more on that? I've been staying out of any forgejo specific package update conversations as I'm not a maintainer of them*, but if that's a problem I can provide input as needed. Don't want anyone to feel excluded or poorly in any way.

*with exception of this conversation as it involves the cadence of Gitea nixpkgs release timings.


Some other things to think of in terms of this conversation overall, what would the impact of each choice when Gitea starts with LTS, would that prevent backporting LTS versions of Gitea if depending on the outcome of these discussions?
