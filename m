From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp-cli: init at 2.3.0
Date: Wed, 15 Feb 2023 14:12:25 +0000
Message-ID: <216443.c1431434015@nixpkgs.nixlore.dev>
In-Reply-To: <216443@nixpkgs.nixlore.dev>
References: <216443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216443#issuecomment-1431434015
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt suggested that the preferred method to package nodejs packages now might be `buildNpmPackage`, which is easier to use and does not rely on codegen. Ref: https://github.com/NixOS/nixpkgs/pull/213590#issuecomment-1419018577
