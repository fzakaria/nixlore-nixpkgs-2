From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Thu, 13 Oct 2022 10:03:15 +0000
Message-ID: <194208.c1277360933@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1277360933
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] We will also want https://github.com/NixOS/nixpkgs/pull/195748, otherwise parsing HTML using `DomDocument` when running a script using `mod_php` on Apache creates an empty document: https://gitlab.gnome.org/GNOME/libxml2/-/issues/399
