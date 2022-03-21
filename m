From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] CODEOWNERS: add @NixOS/systemd for systemd files
Date: Mon, 21 Mar 2022 13:01:39 +0000
Message-ID: <164850.c1073866433@nixpkgs.nixlore.dev>
In-Reply-To: <164850@nixpkgs.nixlore.dev>
References: <164850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164850#issuecomment-1073866433
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/systemd now has write access to nixpkgs. Note that this solution is not scaleable to all the packages, but systemd plays a special role in the project. It would be nice to be able to replace CODEOWNERS to something that userstands nix maintainers.
