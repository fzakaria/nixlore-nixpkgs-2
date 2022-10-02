From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gajim:_1.4.7_=E2=86=92_1.5.1?=
Date: Sun, 02 Oct 2022 14:11:32 +0000
Message-ID: <193456.c1264653367@nixpkgs.nixlore.dev>
In-Reply-To: <193456@nixpkgs.nixlore.dev>
References: <193456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193456#issuecomment-1264653367
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This being an application rather than a `pythonPackage`, I would suggest using an overridden `nbxmpp` rather than bumping it for the whole `pythonPackages` collection.
