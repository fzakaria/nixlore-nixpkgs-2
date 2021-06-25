From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lima: init at 0.4.0
Date: Fri, 25 Jun 2021 09:10:39 +0000
Message-ID: <128052.rc658615878@nixpkgs.nixlore.dev>
In-Reply-To: <128052.patch.06ad02acd14a@nixpkgs.nixlore.dev>
References: <128052@nixpkgs.nixlore.dev> <128052.patch.06ad02acd14a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128052#discussion_r658615878
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -690,6 +690,12 @@
>        fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";
>      }];
>    };
> +  anhduy = {

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
