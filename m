From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Mon, 28 Mar 2022 17:42:20 +0000
Message-ID: <165125.c1080955389@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1080955389
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the logic should be fixed to account for that. It does not really make sense to build the pulseaudio compatibility layer without well, support for pulseaudio.
