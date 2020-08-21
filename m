From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python.nbxmpp:_0.6.10_=E2=86=92_1.0.2;_gajim:_1?= =?utf-8?q?.1.3_=E2=86=92_1.2.2?=
Date: Fri, 21 Aug 2020 07:00:21 +0000
Message-ID: <95785.c678079246@nixpkgs.nixlore.dev>
In-Reply-To: <95785@nixpkgs.nixlore.dev>
References: <95785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95785#issuecomment-678079246
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing & merging.

The contributing guide does not tell what to do when the reviewer suggests changes through the web interface: is it ok to just push the button “apply suggestion” (in which case it produces a new commit that does not comply with the contributing guide)?

IMHO, leaving the suggested changes in a separate commit — during the reviewing time only — makes the life of the reviewer easier: they know that their suggestion have been applied as-is. If I instead squash at once, they have to review all the changes again: this might be better regarding the quality of the review, but slightly more time-consuming.
