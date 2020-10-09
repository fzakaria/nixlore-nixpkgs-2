From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No tray icon for electron apps in swaywm.
Date: Fri, 09 Oct 2020 10:38:39 +0000
Message-ID: <90329.c706107000@nixpkgs.nixlore.dev>
In-Reply-To: <90329@nixpkgs.nixlore.dev>
References: <90329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90329#issuecomment-706107000
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason it is not working anymore... This issue seems to be a huge waste of time because chromium changes the way it handles trays, and electron reverts the changes (a while after) and element (=riot) is sometimes slow to catch changes.

At the moment, I cannot even say who's the culprit for not displaying a status icon.
