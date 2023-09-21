From: "genebean" <genebean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-terminal ignores configuration files, discards gui settings
Date: Thu, 21 Sep 2023 03:13:37 +0000
Message-ID: <256428.c1728703159@nixpkgs.nixlore.dev>
In-Reply-To: <256428@nixpkgs.nixlore.dev>
References: <256428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256428#issuecomment-1728703159
X-GitHub-Login: genebean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on this @Artturin, I added `programs.xfconf.enable` to my config and things seem to work... how is a user supposed to know to do this?
