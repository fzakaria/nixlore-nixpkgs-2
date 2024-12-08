From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Sun, 08 Dec 2024 17:37:05 +0000
Message-ID: <186570.c2526277637@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-2526277637
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running it with `QT_QPA_PLATFORM=xcb cura5` fixed the Wayland issue for me! 🥳🎉
See https://github.com/Ultimaker/Cura/issues/10815#issuecomment-1155078076.
