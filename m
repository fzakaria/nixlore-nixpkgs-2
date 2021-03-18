From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powercap: init at 0.3.1
Date: Thu, 18 Mar 2021 14:55:16 +0000
Message-ID: <115806.rc596948660@nixpkgs.nixlore.dev>
In-Reply-To: <115806.patch.52f33101dcc4@nixpkgs.nixlore.dev>
References: <115806@nixpkgs.nixlore.dev> <115806.patch.52f33101dcc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115806#discussion_r596948660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8201,6 +8201,12 @@
>        fingerprint = "1401 1B63 393D 16C1 AA9C  C521 8526 B757 4A53 6236";
>      }];
>    };
> +  rowanG077 = {

Please put this into a separate commit with the message ``maintainers: add rowanG077``.
