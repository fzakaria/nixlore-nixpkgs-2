From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedriver: init at 0.13.0-2
Date: Thu, 12 Oct 2023 16:37:25 +0000
Message-ID: <259753.rc1357086819@nixpkgs.nixlore.dev>
In-Reply-To: <259753.r1674629206@nixpkgs.nixlore.dev>
References: <259753@nixpkgs.nixlore.dev> <259753.r1674629206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259753#discussion_r1357086819
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onedriver/default.nix b/pkgs/applications/networking/onedriver/default.nix

suggestion: the existing `onedrive` package is in `pkgs/applications/networking/sync/`. Perhaps this should go there, too?
