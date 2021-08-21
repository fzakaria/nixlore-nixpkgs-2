From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-shell: 40.3 -> 40.4
Date: Sat, 21 Aug 2021 12:47:36 +0000
Message-ID: <134960.r735493681@nixpkgs.nixlore.dev>
In-Reply-To: <134960@nixpkgs.nixlore.dev>
References: <134960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134960#pullrequestreview-735493681
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream diff looks good to me, not tested with the change yet.

- https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/40.3...40.4
- https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/40.4/NEWS

> * Don't include hidden search results in keynav [Florian; [#4470](https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/4470)]
> * Always take workarea into account when allocating workspaces [Marco; [!1892](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1892)]
> * Add focus indication for switches [vanadiae; [!1920](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1920)]
> * Fix glitch when dragging window preview in overview [Sebastian; [!1847](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1847)]
> * workspace: Handle skip-taskbar changes  [Daniel; [!1925](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1925)]
> * screenShield: Fix suspend inhibitor accounting [Sebastian; [!1927](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1927)]
> * Fixed crash [Florian; [!1935](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1935)]
> * Misc. bug fixes and cleanups [Florian, Sebastian; [!1921](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1921), [!1926](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1926), [!1932](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1932), [!1938](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1938), [!1945](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1945), [!1950](https://gitlab.gnome.org/GNOME/gnome-shell/-/merge_requests/1950)]
