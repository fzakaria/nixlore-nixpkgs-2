From: "kuznetsss" <kuznetsss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan_1: init at 1.63.0
Date: Tue, 22 Aug 2023 22:59:29 +0000
Message-ID: <250020.c1689032264@nixpkgs.nixlore.dev>
In-Reply-To: <250020@nixpkgs.nixlore.dev>
References: <250020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250020#issuecomment-1689032264
X-GitHub-Login: kuznetsss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A conan_1` builds conan fine, except failing tests. I also used that custom conan to build dependencies for some C++ project and it worked fine.
