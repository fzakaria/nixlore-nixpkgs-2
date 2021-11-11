From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix darwin build
Date: Thu, 11 Nov 2021 22:37:41 +0000
Message-ID: <145493.c966674980@nixpkgs.nixlore.dev>
In-Reply-To: <145493@nixpkgs.nixlore.dev>
References: <145493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145493#issuecomment-966674980
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 145493` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- gnome-hexgl
- gtkmm4
- helvum
- mousai
- vimix-gtk-themes
- whitesur-gtk-theme

  2 packages failed to build:

- gssdp-tools
- gthree

  3 packages built:

- graphene
- gtk4
- gtksourceview5
