From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move "unstable" from version to pname
Date: Mon, 03 May 2021 01:33:00 +0000
Message-ID: <110442.c830981476@nixpkgs.nixlore.dev>
In-Reply-To: <110442@nixpkgs.nixlore.dev>
References: <110442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110442#issuecomment-830981476
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I believe a version is only considered valid if more than one distro has the same version. Otherwise it's first considered a "unique" version.

Not so much. higan is outdated in almost all distros (because they changed the build system radically), but the new version was taken from... Wikidata.
