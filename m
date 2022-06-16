From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cambalache: 0.8.2 -> 0.10.1
Date: Thu, 16 Jun 2022 17:12:20 +0000
Message-ID: <177822.c1157928993@nixpkgs.nixlore.dev>
In-Reply-To: <177822@nixpkgs.nixlore.dev>
References: <177822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177822#issuecomment-1157928993
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, reading https://blogs.gnome.org/xjuan/2022/06/15/cambalache-0-10-0-is-out/, it looks like it needs libhandy and libadwaita to be able to use those widgets. Fixed in f756efc1440
