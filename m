From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloudPackages: update
Date: Sun, 23 Apr 2023 19:49:15 +0000
Message-ID: <227868.rc1174634111@nixpkgs.nixlore.dev>
In-Reply-To: <227868.rc1174633047@nixpkgs.nixlore.dev>
References: <227868@nixpkgs.nixlore.dev> <227868.rc1174633047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227868#discussion_r1174634111
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/26.json b/pkgs/servers/nextcloud/packages/26.json
> @@ -39,6 +39,16 @@
>        "agpl"
>      ]
>    },
> +  "files_markdown": {

It's an old app that was only recently made compatible with recent versions of Nextcloud: https://github.com/icewind1991/files_markdown/issues/200
