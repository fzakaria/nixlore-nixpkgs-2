From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpodder: 3.10.16 -> 3.10.17
Date: Fri, 25 Dec 2020 22:06:58 +0000
Message-ID: <107598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107598
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream release notes:

> This release restores Youtube-DL function. It also includes a lot of fixes and improvements since last release.
>
> Notably: feed update errors now only produce a single notification. See feeds in error via a warning icon next to their title. You'll get the error message in the description (also in settings for the feed in error).

Running this release since weeks, so I can confirm that indeed it's working and also fixes youtube-dl functionality of course.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107598
base-commit: 8dbd5276fe06332a5b8e1215fd2271fb0c6df562
