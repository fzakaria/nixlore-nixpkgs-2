From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=E2=80=9Cdo_not_know_how_to_unpack_source_archive=E2=80=9D_?= =?utf-8?q?when_trying_to_overlay_python_package_(numpy).?=
Date: Mon, 16 Jan 2023 13:58:14 +0000
Message-ID: <211083.c1384099024@nixpkgs.nixlore.dev>
In-Reply-To: <211083@nixpkgs.nixlore.dev>
References: <211083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211083#issuecomment-1384099024
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding `unzip` to `nativeBuildInputs` of `numpy`?
