From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Wed, 05 Jul 2023 15:25:23 +0000
Message-ID: <201562.rc1253278857@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1055006694@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1055006694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1253278857
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2211.section.xml
> @@ -1207,6 +1207,13 @@ services.github-runner.serviceOverrides.SupplementaryGroups = [
>            to configure modern Grafana alerting declaratively.
>          </para>
>        </listitem>
> +      <listitem>

And to 23.11 :(
