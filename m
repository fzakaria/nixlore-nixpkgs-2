From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage: EACCES: permission denied, unlink '/nix/store/...
Date: Fri, 03 Apr 2026 11:45:49 +0000
Message-ID: <174114.c4183142867@nixpkgs.nixlore.dev>
In-Reply-To: <174114@nixpkgs.nixlore.dev>
References: <174114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174114#issuecomment-4183142867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't read all the details of this issue, but `mkYarnPackage` is being removed in:

- https://github.com/NixOS/nixpkgs/pull/493108
- https://github.com/NixOS/nixpkgs/issues/324246
