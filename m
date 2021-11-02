From: "jwoudenberg" <jwoudenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 4.0.5 -> 4.0.7
Date: Tue, 02 Nov 2021 08:41:54 +0000
Message-ID: <143046.r795017116@nixpkgs.nixlore.dev>
In-Reply-To: <143046@nixpkgs.nixlore.dev>
References: <143046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143046#pullrequestreview-795017116
X-GitHub-Login: jwoudenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks great!
- [x] package version fits guidelines
- [x] package build on x86_64-linux and x86_64-darwin
- [x] executables tested on x86_64-linux (all) and x86_64-darwin (only terminal applications. yubikey-manager-qt and yuibikeyoath-desktop are not currently supported on darwin, same as previous versions)
- [x] all depending packages build

Reviewed-by: jwoudenberg <jwoudenberg@users.noreply.github.com>
