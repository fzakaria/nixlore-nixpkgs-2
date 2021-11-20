From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Screen sharing does not work on kde wayland + pipewire
Date: Sat, 20 Nov 2021 16:11:37 +0000
Message-ID: <145174.c974672565@nixpkgs.nixlore.dev>
In-Reply-To: <145174@nixpkgs.nixlore.dev>
References: <145174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145174#issuecomment-974672565
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

90% sure https://invent.kde.org/plasma/xdg-desktop-portal-kde/-/blob/master/src/waylandintegration.cpp#L452 does not get reached.
