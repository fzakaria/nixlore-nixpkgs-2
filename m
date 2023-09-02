From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] feat: vault-ssh-helper
Date: Sat, 02 Sep 2023 14:12:28 +0000
Message-ID: <252638.rc1313840568@nixpkgs.nixlore.dev>
In-Reply-To: <252638.r1608314118@nixpkgs.nixlore.dev>
References: <252638@nixpkgs.nixlore.dev> <252638.r1608314118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252638#discussion_r1313840568
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -55,6 +55,8 @@
>  
>  - [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings) and the daemons are enabled at [services.nncp](#opt-services.nncp.caller.enable).
>  
> +- [vault-ssh-helper](https://github.com/hashicorp/vault-ssh-helper). Vault SSH Agent is used to enable one time keys and passwords.
> +

```suggestion
```

This section is for new services, not for new packages.
Please remove :)
