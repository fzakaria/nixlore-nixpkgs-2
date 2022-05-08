From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 08 May 2022 22:52:26 +0000
Message-ID: <172032.rc867551689@nixpkgs.nixlore.dev>
In-Reply-To: <172032.patch.6eab16313f83@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev> <172032.patch.6eab16313f83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#discussion_r867551689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -0,0 +1,147 @@
> [...]
> +, aacgain ? null
> +, essentia-extractor ? null
> +, ffmpeg ? null
> +, flac ? null
> +, imagemagick ? null
> +, keyfinder-cli ? null
> +, mp3gain ? null
> +, mp3val ? null

Same here.
