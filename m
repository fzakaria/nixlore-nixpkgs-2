From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/chrony: Let Chrony control/track RTC drift
Date: Sat, 18 Nov 2023 16:58:28 +0000
Message-ID: <259405.c1817569777@nixpkgs.nixlore.dev>
In-Reply-To: <259405@nixpkgs.nixlore.dev>
References: <259405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259405#issuecomment-1817569777
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed. Remove `rtcsync` from `extraConfig`.
