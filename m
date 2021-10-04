From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_meson:_0.57.1_=E2=86=92_0.58.0?=
Date: Mon, 04 Oct 2021 16:23:00 +0000
Message-ID: <124806.c933646190@nixpkgs.nixlore.dev>
In-Reply-To: <124806@nixpkgs.nixlore.dev>
References: <124806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124806#issuecomment-933646190
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Pamplemousse gst_all_1.gst-plugins-base 1.18.5 fixes building with meson >=0.58:

https://gitlab.freedesktop.org/gstreamer/gst-plugins-base/-/commit/90903917a8185e0f9add7af8153ae2fc9875fdcb

It also built fine using meson 0.59.2 . Not sure if there is a preference for going to meson 0.58.x or 0.59.x.
