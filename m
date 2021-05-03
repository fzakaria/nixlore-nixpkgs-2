From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Mon, 03 May 2021 21:09:58 +0000
Message-ID: <117081.c831535829@nixpkgs.nixlore.dev>
In-Reply-To: <117081@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#issuecomment-831535829
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LEXUGE I tried the Fedora workaround patch on my sister’s laptop, and while it still complains, at least it does not seem to be clearing the password field as described on https://gitlab.gnome.org/GNOME/gdm/-/issues/691 any more (I did reproduce it with unpatched 40.0). I managed to log in with fingerprint as well.

Could you verify if it fixes the issue you had?
