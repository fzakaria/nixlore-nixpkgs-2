From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list: add a GDPR note, avoid unnecessary data collection
Date: Fri, 17 Jul 2020 12:16:38 +0000
Message-ID: <93343.rc456404565@nixpkgs.nixlore.dev>
In-Reply-To: <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
References: <93343@nixpkgs.nixlore.dev> <93343.patch.f13283c3f545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93343#discussion_r456404565
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6445,6 +6454,7 @@
>      github = "Profpatsch";
>      githubId = 3153638;
>      name = "Profpatsch";
> +    pronoun = "he/him";

```suggestion
    pronouns = "he/him";
```
