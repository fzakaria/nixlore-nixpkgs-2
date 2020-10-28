From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] update tmux-resurrect and tmux-continuum
Date: Wed, 28 Oct 2020 22:03:07 +0000
Message-ID: <101971.rc513788979@nixpkgs.nixlore.dev>
In-Reply-To: <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
References: <101971@nixpkgs.nixlore.dev> <101971.patch.90fd158c7998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101971#discussion_r513788979
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -70,8 +70,8 @@ in rec {
>      src = fetchFromGitHub {

:arrow_up: Could we update the `version` attribute to reflect the commit date of https://github.com/tmux-plugins/tmux-continuum/commit/26eb5ffce0b559d682b9f98c8d4b6c370ecb639b
