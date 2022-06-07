From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efficient-compression-tool: init at 0.9.1
Date: Tue, 07 Jun 2022 19:26:19 +0000
Message-ID: <170014.c1149076258@nixpkgs.nixlore.dev>
In-Reply-To: <170014@nixpkgs.nixlore.dev>
References: <170014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170014#issuecomment-1149076258
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated to the latest version and modified the build system so it uses `libpng` from `nixpkgs`. I don't think this is technically supported, but the resulting binary seems to function.
