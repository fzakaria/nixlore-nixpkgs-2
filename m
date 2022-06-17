From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_No_such_schema_=E2=80=9Corg.gnome.mutter=E2=80=9D?=
Date: Fri, 17 Jun 2022 10:03:39 +0000
Message-ID: <114514.c1158715877@nixpkgs.nixlore.dev>
In-Reply-To: <114514@nixpkgs.nixlore.dev>
References: <114514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114514#issuecomment-1158715877
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need `extraGSettingsOverridePackages = [ pkgs.gnome.muttter ];`
