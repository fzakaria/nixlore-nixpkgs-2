From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yarn2nix: mkYarnPackage: ln: failed to create symbolic link - File exists
Date: Fri, 03 Apr 2026 11:48:25 +0000
Message-ID: <216200.c4183150437@nixpkgs.nixlore.dev>
In-Reply-To: <216200@nixpkgs.nixlore.dev>
References: <216200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216200#issuecomment-4183150437
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yarn2nix` is being removed in:

- https://github.com/NixOS/nixpkgs/pull/493108
- https://github.com/NixOS/nixpkgs/issues/324246

Please report any issues with `yarn{Config,Build}Hook` and `fetchYarnDeps` in a new issue.
