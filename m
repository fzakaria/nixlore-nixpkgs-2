From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-themes-extra: Make gtk2 dependency optional
Date: Mon, 05 Jan 2026 18:04:43 +0000
Message-ID: <151290.c3711539514@nixpkgs.nixlore.dev>
In-Reply-To: <151290@nixpkgs.nixlore.dev>
References: <151290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151290#issuecomment-3711539514
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar This is still very useful. As I said in https://github.com/NixOS/nixpkgs/pull/278941, many programs have broken dark theme without this package, e.g., localsend (flutter), pot (tauri), jabref (jfx). Installing this package can fix those problem without pulling in gtk2.
