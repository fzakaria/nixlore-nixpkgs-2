From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] GNOME: more updates
Date: Thu, 08 Dec 2022 13:53:46 +0000
Message-ID: <202384.c1342772431@nixpkgs.nixlore.dev>
In-Reply-To: <202384@nixpkgs.nixlore.dev>
References: <202384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202384#issuecomment-1342772431
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: What is the status of the [GNOME X11 regression](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/6054#note_1609272) in mutter 43.2? It looks like https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/2694 is backported and fedora [dropped](https://src.fedoraproject.org/rpms/mutter/c/1616d5a35cd320fe2524d000b7aaab08b0e04080) the revert [^1]

[^1]: ... and we didn't drop the revert? https://github.com/NixOS/nixpkgs/blob/39331144/pkgs/desktops/gnome/core/mutter/default.nix#L76
