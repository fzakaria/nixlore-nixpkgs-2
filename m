From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Tue, 24 May 2022 17:31:26 +0000
Message-ID: <169464.c1136242526@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1136242526
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We now see this on 21.11

```console
- system: `"x86_64-linux"`
- host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
- channels(root): `"nixos-21.11.337635.cbd40c72b26"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
