From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: Switch from llvmPackages_latest to llvmPackages
Date: Tue, 30 Mar 2021 14:53:05 +0000
Message-ID: <116736.c810327778@nixpkgs.nixlore.dev>
In-Reply-To: <116736@nixpkgs.nixlore.dev>
References: <116736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-810327778
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to implement https://github.com/NixOS/nixpkgs/pull/116736#issuecomment-808227014 in https://github.com/NixOS/nixpkgs/pull/118076 but unfortunately `llvm` and `clang` are used much more than I've expected.
