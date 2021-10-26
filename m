From: "cleeyv" <cleeyv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add cleeyv as nixpkgs maintainer
Date: Tue, 26 Oct 2021 21:50:42 +0000
Message-ID: <142912.rc736948266@nixpkgs.nixlore.dev>
In-Reply-To: <142912.rc736928018@nixpkgs.nixlore.dev>
References: <142912@nixpkgs.nixlore.dev> <142912.rc736928018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142912#discussion_r736948266
X-GitHub-Login: cleeyv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2143,6 +2143,12 @@
>      githubId = 199180;
>      name = "Claes Wallin";
>    };
> +  cleeyv = {

I'm not sure what you mean by unused. I made the PR for adding a maintainer entry for myself to go along with adding myself to the jitsi maintainers list https://github.com/NixOS/nixpkgs/commit/05fd40540589f92c9f0ce6d8100ce2a838c44d14 after my PR for jibri was merged https://github.com/NixOS/nixpkgs/pull/139948. 

Thanks @happysalada for merging this quickly! By adding me to the jitsi maintainers team before I was on the maintainers list we had accidentally broken the master branch until this was merged.
