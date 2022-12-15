From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 10:24:43 +0000
Message-ID: <205190.rc1049466120@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1218950063@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1218950063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049466120
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/design.md b/lib/path/design.md
> @@ -0,0 +1,196 @@
> +# Path library design

Rename the file to `README.md`, which could generally be a good convention to document design in the source – it's visible on GitHub and there is an implicit convention in software already to provide meta-information in `README` files per directory.

```suggestion
# Path library
```

The first sentence aptly says what it's about. But I'm not religious about the headline.
