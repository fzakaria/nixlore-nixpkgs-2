From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgx-generic: init
Date: Sun, 02 May 2021 02:53:54 +0000
Message-ID: <121459.c830731171@nixpkgs.nixlore.dev>
In-Reply-To: <121459@nixpkgs.nixlore.dev>
References: <121459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121459#issuecomment-830731171
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://gist.github.com/b5c1e4bd963d8a9015c49a3cdc108c33

Very curious build failure. Not entirely sure where the non-determinism came from here (note that `kgx-enums.h` is a Meson-generated file).
