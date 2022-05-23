From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYarnPackage: EACCES: permission denied, unlink '/nix/store/...
Date: Mon, 23 May 2022 20:39:37 +0000
Message-ID: <174114.c1135117151@nixpkgs.nixlore.dev>
In-Reply-To: <174114@nixpkgs.nixlore.dev>
References: <174114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174114#issuecomment-1135117151
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you paste the contents of `yarn-error.log` (run the nix-build command with `--keep-failed` flag).
