From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plexamp: 4.4.0 -> 4.5.0
Date: Mon, 24 Oct 2022 08:43:57 +0000
Message-ID: <196996.rc1003047231@nixpkgs.nixlore.dev>
In-Reply-To: <196996.rc1002778900@nixpkgs.nixlore.dev>
References: <196996@nixpkgs.nixlore.dev> <196996.rc1002778900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196996#discussion_r1003047231
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -33,7 +33,7 @@ in appimageTools.wrapType2 {
>    meta = with lib; {
>      description = "A beautiful Plex music player for audiophiles, curators, and hipsters";
>      homepage = "https://plexamp.com/";
> -    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/46";
> +    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/47";

```suggestion
    changelog = "https://forums.plex.tv/t/plexamp-release-notes/221280/48";
```
