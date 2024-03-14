From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansicolors: init at 1.0.2
Date: Thu, 14 Mar 2024 15:35:31 +0000
Message-ID: <244830.c1997741087@nixpkgs.nixlore.dev>
In-Reply-To: <244830@nixpkgs.nixlore.dev>
References: <244830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244830#issuecomment-1997741087
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> now nix run 'nixpkgs#luarocks-packages-updater' 

`luarocks-packages-updater update` is too slow. Is it possible to only `luarocks-packages-updater update XXX YYY` not update all?
