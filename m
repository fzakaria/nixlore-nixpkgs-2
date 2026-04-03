From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yarn2nix` and `peerDependencies`
Date: Fri, 03 Apr 2026 11:49:55 +0000
Message-ID: <140088.c4183154446@nixpkgs.nixlore.dev>
In-Reply-To: <140088@nixpkgs.nixlore.dev>
References: <140088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140088#issuecomment-4183154446
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarn2nix` is being removed in:

- https://github.com/NixOS/nixpkgs/pull/493108
- https://github.com/NixOS/nixpkgs/issues/324246

Please report any issues with `yarn{Config,Build}Hook` and `fetchYarnDeps` in a new issue.
