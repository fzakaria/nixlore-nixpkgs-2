From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dbx: 0.5.0
Date: Sun, 24 Jul 2022 15:57:09 +0000
Message-ID: <182217.rc928278616@nixpkgs.nixlore.dev>
In-Reply-To: <182217@nixpkgs.nixlore.dev>
References: <182217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182217#discussion_r928278616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dbx/default.nix b/pkgs/development/python-modules/dbx/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    "test_no_runs_run_submit"
> +    "test_payload_keys"
> +    "test_trace_runs"
> +    # fails because of dbfs CLI wrong call
> +    "test_dbfs_unknown_user"
> +    "test_dbfs_no_root"
> +  ];
> +

```suggestion

```
