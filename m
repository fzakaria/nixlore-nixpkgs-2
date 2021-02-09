From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retext: fix XDG desktop file
Date: Tue, 09 Feb 2021 16:44:15 +0000
Message-ID: <112530.c776075830@nixpkgs.nixlore.dev>
In-Reply-To: <112530@nixpkgs.nixlore.dev>
References: <112530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112530#issuecomment-776075830
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I didn't realize that the package version was over two years old. Attempting to move to 7.2.0 results in:

> Building wheels is disabled, because it breaks .desktop files. See issues #452 and #497 for details.

So maybe this could have been solved with an update instead. Unfortunately, I don't have the know-how to package Python programs.
