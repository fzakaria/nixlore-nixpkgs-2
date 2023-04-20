From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: 0.6 -> 0.6.1
Date: Thu, 20 Apr 2023 19:09:11 +0000
Message-ID: <227213.c1516815579@nixpkgs.nixlore.dev>
In-Reply-To: <227213@nixpkgs.nixlore.dev>
References: <227213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227213#issuecomment-1516815579
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not changing the state to better or worth. The cursor appears to big 2-4x normal size, dialogs missing titelbar/look weird, xeyes test if it's nativ wayland was successful (so it's not running under xwayland), trying to add qt5.qtwayland didn't help either.
