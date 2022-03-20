From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gnome: be pipewire by default
Date: Sun, 20 Mar 2022 20:50:21 +0000
Message-ID: <163075.r915149121@nixpkgs.nixlore.dev>
In-Reply-To: <163075@nixpkgs.nixlore.dev>
References: <163075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163075#pullrequestreview-915149121
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Been using this patch for a couple of days. :+1:

Was experiencing issue #163399 (tested by disabling gnome-remote-desktop, which fixed that issue, then renabled it and cherry-picked this commits into my main branch which also fixed the audio/video playback issues I was experiencing)

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
