From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Thu, 17 Sep 2020 19:14:02 +0000
Message-ID: <91250.c694442814@nixpkgs.nixlore.dev>
In-Reply-To: <91250@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#issuecomment-694442814
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactored to use standalone generated `node-packages.nix` without touching global `nodePackages`.
