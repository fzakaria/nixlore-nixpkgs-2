From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make `rev` optional for `fetchFromGit` if `useFetchGit` is set to true
Date: Tue, 30 Nov 2021 17:27:08 +0000
Message-ID: <146991.c982856032@nixpkgs.nixlore.dev>
In-Reply-To: <146991@nixpkgs.nixlore.dev>
References: <146991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146991#issuecomment-982856032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case I think that another PR should address that, right?

I don't think we really need to do this. If nix had proper types this would be avoided but I don't think we should emulate proper types.
