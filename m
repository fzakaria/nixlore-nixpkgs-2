From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack: Screensharing broken (4.33.84/4.33.90)
Date: Tue, 12 Sep 2023 07:53:33 +0000
Message-ID: <254522.c1715192104@nixpkgs.nixlore.dev>
In-Reply-To: <254522@nixpkgs.nixlore.dev>
References: <254522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254522#issuecomment-1715192104
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 greetings, I just tried screensharing in slack  4.34.115 64-bit ( master )

worked for me

```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230912.35e3b6f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

also this is using wayland
