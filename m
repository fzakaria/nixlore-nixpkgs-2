From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Update Broke EasyEffects
Date: Wed, 09 Feb 2022 06:38:01 +0000
Message-ID: <158476.c1033401735@nixpkgs.nixlore.dev>
In-Reply-To: <158476@nixpkgs.nixlore.dev>
References: <158476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158476#issuecomment-1033401735
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Obikawa do you have audio artifacts/glitches when you run both pavucontrol AND easyeffects (against pipewire ofc)? I do. If I run:

- pavucontrol alone: audio ok
- easyeffects (6.2.3) alone: audio ok
- both: audio click a lot, like insane lagging
- none: audio ok

Anything like that? (if so, I'll open a different issue)
