From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] convenient-test-manager: init at 1.2.1
Date: Mon, 02 Jan 2023 20:42:50 +0000
Message-ID: <208778.rc1060184515@nixpkgs.nixlore.dev>
In-Reply-To: <208778@nixpkgs.nixlore.dev>
References: <208778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208778#discussion_r1060184515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5138,6 +5138,12 @@
>      githubId = 15957973;
>      name = "Jeffry Molanus";
>    };
> +  gilice = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
