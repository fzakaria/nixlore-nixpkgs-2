From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.rygel: 0.40.3 -> 0.40.4
Date: Sat, 04 Jun 2022 11:39:15 +0000
Message-ID: <176183.r995797591@nixpkgs.nixlore.dev>
In-Reply-To: <176183@nixpkgs.nixlore.dev>
References: <176183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176183#pullrequestreview-995797591
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://gitlab.gnome.org/GNOME/rygel/-/compare/rygel-0.40.3...rygel-0.40.4
```
0.40.4 (stable)
===============

 - Do not install UI file if preferences are not built

Renderer:
 - Fix critical if mime_type is missing

Tracker3:
 - Do not exit if service is missing

MediaExport:
 - Fix running without media indexing

Bugs fixed in this release:
 - https://gitlab.gnome.org/GNOME/rygel/issues/160
 - https://gitlab.gnome.org/GNOME/rygel/issues/196
 - https://gitlab.gnome.org/GNOME/rygel/issues/208

All contributors to this release:
 - Jens Georg <mail@jensge.org>
 - Pawan Chitrakar <chautari@gmail.com>
 - Aleksandr Melman <Alexmelman88@gmail.com>

Added/updated translations:
 - ne.po, courtesy of Pawan Chitrakar
 - ru.po, courtesy of Aleksandr Melman
```
Looks safe

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
