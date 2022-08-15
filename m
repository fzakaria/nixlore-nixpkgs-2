From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add application actions to .desktop file
Date: Mon, 15 Aug 2022 11:03:22 +0000
Message-ID: <186498.r1072493705@nixpkgs.nixlore.dev>
In-Reply-To: <186498@nixpkgs.nixlore.dev>
References: <186498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186498#pullrequestreview-1072493705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the best maintained upstream desktop file (there are multiple floating around). They also provide a way to enter the profile manager. The casing of all actions is very odd though.

https://github.com/mozilla/gecko-dev/blob/master/taskcluster/docker/firefox-flatpak/org.mozilla.firefox.desktop
