From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support:_Quote_expansions_inside_`${?= =?utf-8?q?=E2=80=A6}`?=
Date: Tue, 29 Nov 2022 13:43:53 +0000
Message-ID: <203560.c1330672955@nixpkgs.nixlore.dev>
In-Reply-To: <203560@nixpkgs.nixlore.dev>
References: <203560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203560#issuecomment-1330672955
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change looks good, however you have to target staging rather than master since it triggers too many rebuilds
