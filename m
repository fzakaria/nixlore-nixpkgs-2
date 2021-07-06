From: "brechtcs" <brechtcs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twurl: init at 0.9.6
Date: Tue, 06 Jul 2021 19:19:27 +0000
Message-ID: <129174.rc664817959@nixpkgs.nixlore.dev>
In-Reply-To: <129174.rc663450836@nixpkgs.nixlore.dev>
References: <129174@nixpkgs.nixlore.dev> <129174.rc663450836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129174#discussion_r664817959
X-GitHub-Login: brechtcs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1512,6 +1512,12 @@
> [...]
>      name = "Break Yang";
>    };
> +  brecht = {
> +    email = "brecht.savelkoul@alumni.lse.ac.uk";
> +    github = "brechtcs";
> +    githubId = 6107054;
> +    name = "Brecht Savelkoul";
> +  };

Rebased and separated the changes into two commits. It's fine to keep both of them together in one PR though, right?
