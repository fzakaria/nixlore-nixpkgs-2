From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 7.0.7 -> 7.0.8
Date: Fri, 20 Jan 2023 12:56:19 +0000
Message-ID: <211378.c1398340609@nixpkgs.nixlore.dev>
In-Reply-To: <211378@nixpkgs.nixlore.dev>
References: <211378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211378#issuecomment-1398340609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pyres
- python311Packages.pyres

  8 packages failed to build:

- discourse
- discourseAllPlugins
- mailman-web
- python310Packages.python-redis-lock
- python311Packages.django-q
- python311Packages.django-redis
- python311Packages.pecan
- python311Packages.python-redis-lock

  11 packages built:

- baserow
- netbox
- python310Packages.django-q
- python310Packages.django-redis
- python310Packages.logutils
- python310Packages.pecan
- python310Packages.ray
- python311Packages.logutils
- redis
- sambaFull (samba4Full)
- suricata
