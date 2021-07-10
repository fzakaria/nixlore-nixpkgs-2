From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] plasma5: 5.21.5 -> 5.22
Date: Sat, 10 Jul 2021 15:24:47 +0000
Message-ID: <127389.c877655206@nixpkgs.nixlore.dev>
In-Reply-To: <127389@nixpkgs.nixlore.dev>
References: <127389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127389#issuecomment-877655206
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I've been using this PR for a week now without a hitch. I don't get the error notification nor the blurriness mentioned by @jakobrs either. Applications running in Xwayland are blurry when scaled, but they have always been that way. Wayland-native applications are crisp as a cookie even with scaling. Can't say anything about Konsole since I only use Alacritty.

EDIT: and I have NixOS/nixpkgs#117102 applied on top of this
