From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-03-23
Date: Mon, 04 Apr 2022 06:08:13 +0000
Message-ID: <165406.c1087152544@nixpkgs.nixlore.dev>
In-Reply-To: <165406@nixpkgs.nixlore.dev>
References: <165406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165406#issuecomment-1087152544
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Video playback is broken in Firefox and Chromium, running in sway. Using a Chromium from master does not fix it, so probably something related to the compositor or drm stack.

Nevermind, this was not related to any staging-next changes. Just some pulseaudio/pipewire issue and the video playback waiting for audo sync 😅
