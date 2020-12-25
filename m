From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-minimock: init at 3.0.8
Date: Fri, 25 Dec 2020 10:28:56 +0000
Message-ID: <107509.rc548851992@nixpkgs.nixlore.dev>
In-Reply-To: <107509.rc548744404@nixpkgs.nixlore.dev>
References: <107509@nixpkgs.nixlore.dev> <107509.rc548744404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107509#discussion_r548851992
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8573,6 +8573,12 @@
>      githubId = 1040871;
>      name = "Mathis Antony";
>    };
> +  svrana = {

@svrana
your PR should have eventually two commits:
```
maintainers: add svrana
<package-name>: init at <version>
```
And in the 2nd commit put yourself in the maintainers list.

Closed https://github.com/NixOS/nixpkgs/pull/107559 for the sake of this.
