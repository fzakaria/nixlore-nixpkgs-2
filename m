From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please, update `nixos-unstable` channel, if it is possible - more frequently, so contributors can test and contribute
Date: Sun, 14 Jun 2020 18:07:02 +0000
Message-ID: <90384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90384
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I am for a long time can not update on the `nixos-unstable`, last one there was `keepass` inconsistent patching blocker, but I and other contributor addressed it properly.

`nixos-unstable` last updated a week ago (https://status.nixos.org/), writing basically because I wait for a release to be able to close the other Report. I am waiting from [July 3](https://github.com/NixOS/nixpkgs/pull/89393) to test it and close its according [Report](https://github.com/NixOS/nixpkgs/issues/88999). Since one should be careful with stash of all secrets, I am waiting on the properly consolidated `nixos-unstable` update to arrive.

`nixpkgs-unstable` was released recently, and `nixos-unstable` passed tests successfully recently: https://hydra.nixos.org/job/nixos/trunk-combined/tested.
Me, waiting July 3 merges not hit the channel, IDK how much checkout is older, and so contributors wait.

**Expected behavior**

Be able to update on `nixos-unstable`. I couldn't switch the revision of NixOS for quite some time.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 20.09pre214209.f098b0dd2cd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre228622.029a5de0839, unstable-20.09pre226148.0f5ce2fac0c, nixpkgs-20.09pre226586.571212eb839"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90384
