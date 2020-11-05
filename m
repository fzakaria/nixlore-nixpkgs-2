From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slack: add auto-updater script
Date: Thu, 05 Nov 2020 08:45:49 +0000
Message-ID: <102694.c722233214@nixpkgs.nixlore.dev>
In-Reply-To: <102694@nixpkgs.nixlore.dev>
References: <102694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102694#issuecomment-722233214
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I really appreciate this effort, but I feel like it would be better to work on the @r-ryantm bot as a community tool instead of creating an alternative? I do not personally like including scripts with such a limited usage in `nixpkgs`, the repo as well as the nix store is growing painfully and I feel like we need to work on tech debt and not I feel like this is just creating another one.
