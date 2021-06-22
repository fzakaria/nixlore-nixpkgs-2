From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add section on sshfs file systems
Date: Tue, 22 Jun 2021 12:56:54 +0000
Message-ID: <127783.rc656193591@nixpkgs.nixlore.dev>
In-Reply-To: <127783.patch.21a5268b26fc@nixpkgs.nixlore.dev>
References: <127783@nixpkgs.nixlore.dev> <127783.patch.21a5268b26fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127783#discussion_r656193591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/sshfs-file-systems.section.md b/nixos/doc/manual/configuration/sshfs-file-systems.section.md
> @@ -0,0 +1,111 @@
> [...]
> +:::
> +
> +### Troubleshooting {#sec-sshfs-troubleshooting}
> +
> +If you're having a hard time figuring out why mounting is failing,
> +you can add the option `"debug"`. This enables a verbose log in SSHFS
> +that you can access via
> +```shellSession

```suggestion
```ShellSession
```
