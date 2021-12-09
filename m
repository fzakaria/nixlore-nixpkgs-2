From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/python: Add CPython update schedule
Date: Thu, 09 Dec 2021 20:33:14 +0000
Message-ID: <149919.rc766133709@nixpkgs.nixlore.dev>
In-Reply-To: <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
References: <149919@nixpkgs.nixlore.dev> <149919.patch.3709e8aaf2ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149919#discussion_r766133709
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1632,3 +1632,25 @@ would be:
> [...]
> +With [PEP 602](https://www.python.org/dev/peps/pep-0602/), CPython now
> +follows a yearly release cadence. In nixpkgs, all supported interpreters
> +are made availaable, but only the most recent two
> +interpreters package sets are built; this is a compromise between being
> +the latest interpreter, and what the majority of the python packages support.
> +
> +New CPython interpreters are released in October. Generally, it takes some
> +time for the majority of active python projects to support the latest stable

```suggestion
time for the majority of active Python projects to support the latest stable
```
