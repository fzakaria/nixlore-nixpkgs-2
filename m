From: "cadkin" <cadkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clazy: init at 1.11
Date: Sun, 26 Mar 2023 16:22:22 +0000
Message-ID: <223254.c1484148963@nixpkgs.nixlore.dev>
In-Reply-To: <223254@nixpkgs.nixlore.dev>
References: <223254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223254#issuecomment-1484148963
X-GitHub-Login: cadkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee Our derivations look pretty similar, you can checkout mine [here](https://github.com/cadkin/nixpkgs/tree/qtcreator/pkgs/development/tools/qtcreator). I'm not quite ready to open a PR as I still need to figure out a couple of things - mainly how to deterministically introduce the configuration options for `clazy` and `clang-tools`.
