From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.redhat.java: init at 0.76.0
Date: Sun, 21 Mar 2021 16:55:36 +0000
Message-ID: <116941.c803621638@nixpkgs.nixlore.dev>
In-Reply-To: <116941@nixpkgs.nixlore.dev>
References: <116941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116941#issuecomment-803621638
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jdk` does not have a `version` attribute on Darwin: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/openjdk/darwin/default.nix
