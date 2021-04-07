From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.9.4 -> 13.10.2
Date: Wed, 07 Apr 2021 21:23:16 +0000
Message-ID: <118736.c815274071@nixpkgs.nixlore.dev>
In-Reply-To: <118736@nixpkgs.nixlore.dev>
References: <118736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118736#issuecomment-815274071
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is interesting: 

```
WARNING: This version of GitLab depends on gitlab-shell 13.17.0, but you're running 13.15.1. Please update gitlab-shell.
```

Previously it would say we were running version `unknown`, so this is not necessarily bad compared to before and everything seems to work.
