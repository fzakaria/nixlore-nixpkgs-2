From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add application actions to .desktop file
Date: Mon, 15 Aug 2022 11:07:25 +0000
Message-ID: <186498.c1214892703@nixpkgs.nixlore.dev>
In-Reply-To: <186498@nixpkgs.nixlore.dev>
References: <186498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186498#issuecomment-1214892703
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Chromium has "New Window" and "New Incognito Window" too. Even the linked desktop file has them, thanks to a weird override: [`Name[en-GB]=New Private Window`](https://github.com/mozilla/gecko-dev/blob/master/taskcluster/docker/firefox-flatpak/org.mozilla.firefox.desktop#L189)
