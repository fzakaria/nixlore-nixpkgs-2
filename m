From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] discourse: Updates and fixes
Date: Wed, 14 Jul 2021 11:21:53 +0000
Message-ID: <129464.rc669521470@nixpkgs.nixlore.dev>
In-Reply-To: <129464.rc669454318@nixpkgs.nixlore.dev>
References: <129464@nixpkgs.nixlore.dev> <129464.rc669454318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129464#discussion_r669521470
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/update.py b/pkgs/servers/web-apps/discourse/update.py
> @@ -8,17 +8,22 @@
>  import re
>  import logging
>  import subprocess
> -import pathlib

Oh, whoops. Fixed it and added the latest update to `2.7.5`.
