From: "flintflump" <flintflump@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tangram won't work properly due to bwrap issues
Date: Thu, 03 Nov 2022 09:28:03 +0000
Message-ID: <197085.c1301835250@nixpkgs.nixlore.dev>
In-Reply-To: <197085@nixpkgs.nixlore.dev>
References: <197085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197085#issuecomment-1301835250
X-GitHub-Login: flintflump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`epiphany` is broken for me, too. The bug seems to also affect evolution right now on nixos-unstable, since the message preview pane stopped working a few days ago. "WebKitWebProcess crashed" and journalctl logs the bwrap error message.
