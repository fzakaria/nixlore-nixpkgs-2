From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nimPackages.eris: init at 20230201
Date: Thu, 02 Feb 2023 21:11:35 +0000
Message-ID: <214037.c1414378409@nixpkgs.nixlore.dev>
In-Reply-To: <214037@nixpkgs.nixlore.dev>
References: <214037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214037#issuecomment-1414378409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `nimPackages.getdns` isn't building for LLVM and that is breaking the build for darwin.
