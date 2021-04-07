From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] yubikey-manager: 3.1.2 -> 4.0.1
Date: Wed, 07 Apr 2021 14:12:56 +0000
Message-ID: <118725.r630045609@nixpkgs.nixlore.dev>
In-Reply-To: <118725@nixpkgs.nixlore.dev>
References: <118725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118725#pullrequestreview-630045609
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [ ] Diff needs changes, has an override in the default python package set.
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:

```
10 packages built:
aws-adfs gen-oath-safe python38Packages.fido2 python38Packages.solo-python python39Packages.aws-adfs python39Packages.fido2 python39Packages.solo-python yubikey-manager yubikey-manager-qt yubioath-desktop
```
