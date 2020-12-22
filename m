From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] telegram-desktop crashes on startup on wayland (GNOME)
Date: Tue, 22 Dec 2020 14:12:02 +0000
Message-ID: <107367.c749558977@nixpkgs.nixlore.dev>
In-Reply-To: <107367@nixpkgs.nixlore.dev>
References: <107367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107367#issuecomment-749558977
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I don't think there's anything we can do here (apart from finding a workaround but I don't use GNOME so I cannot help with that).

Actually there is, you could backport the Telegram update from nixpkgs-unstable which fixes this problem.
