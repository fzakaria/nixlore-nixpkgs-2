From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: explain bulk package set updates
Date: Sun, 20 Jun 2021 15:49:42 +0000
Message-ID: <127427.rc654954190@nixpkgs.nixlore.dev>
In-Reply-To: <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
References: <127427@nixpkgs.nixlore.dev> <127427.patch.7ea416c94bc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127427#discussion_r654954190
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1602,3 +1602,29 @@ The following rules are desired to be respected:
> [...]
> +updates, because they either are a very fragile component in the python
> +ecosystem, like for example the `hypothesis` package, or packages that have
> +no maintainer, so maintenance falls back to the package set maintainers.
> +
> +### Updating packages in bulk
> +
> +There is a tool to update alot of python libraries in bulk, it exists at
> +`./maintainers/scripts/update-python-libraries` with this repository.

```suggestion
`maintainers/scripts/update-python-libraries` with this repository.
```
