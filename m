From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuldaq: init at 1.2.0
Date: Tue, 06 Jul 2021 23:52:57 +0000
Message-ID: <129469.rc664946602@nixpkgs.nixlore.dev>
In-Reply-To: <129469.patch.81773dc094ce@nixpkgs.nixlore.dev>
References: <129469@nixpkgs.nixlore.dev> <129469.patch.81773dc094ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129469#discussion_r664946602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12024,4 +12024,10 @@
>      github = "zupo";
>      githubId = 311580;
>    };
> +  simonkampe = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
