From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: small formatting improvements
Date: Sun, 06 Dec 2020 03:12:35 +0000
Message-ID: <105969.rc536943025@nixpkgs.nixlore.dev>
In-Reply-To: <105969.patch.4c812ea569d9@nixpkgs.nixlore.dev>
References: <105969@nixpkgs.nixlore.dev> <105969.patch.4c812ea569d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105969#discussion_r536943025
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -93,23 +94,23 @@ services.httpd.extraModules = [
>      </para>
>      <para>
>  <screen>
> -<prompt>$ </prompt> svn create REPO_NAME

The spaces are supposed to be in prompt so that it is not copied.
