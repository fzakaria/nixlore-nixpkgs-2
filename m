From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_40_=E2=86=92_41?=
Date: Thu, 07 Oct 2021 00:48:25 +0000
Message-ID: <139144.c937355063@nixpkgs.nixlore.dev>
In-Reply-To: <139144@nixpkgs.nixlore.dev>
References: <139144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139144#issuecomment-937355063
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, that does not look like something that should fail:

https://gitlab.gnome.org/GNOME/tracker/-/blob/255c935754ca6c0b6a0e05fd411c21c7364ea5cd/tests/libtracker-sparql/tracker-resource-test.c#L61

I was not able to reproduce it so probably something transient.
