From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 02:24:17 +0000
Message-ID: <98014.c693130230@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693130230
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example:
system installation -> `/nix/var/nix/profiles/system/sw/lib/chromium-extensions/ublock-origin`
user installation -> `/nix/var/nix/profiles/per-user/ryne/profile/lib/chromium-extensions/ublock-origin`
