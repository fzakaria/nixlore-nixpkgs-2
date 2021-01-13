From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: 2020.10 -> 2021.01
Date: Wed, 13 Jan 2021 02:37:30 +0000
Message-ID: <109236.c759164948@nixpkgs.nixlore.dev>
In-Reply-To: <109236@nixpkgs.nixlore.dev>
References: <109236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109236#issuecomment-759164948
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this message while building:

```
===================== WARNING ======================
CONFIG_OF_EMBED is enabled. This option should only
be used for debugging purposes. Please use
CONFIG_OF_SEPARATE for boards in mainline.
See doc/README.fdt-control for more info.
====================================================
```

But I'll ignore it if everything works, since I don't know if it's related to the update.
