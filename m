From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vivaldi: remove gstreamer
Date: Tue, 21 Jul 2020 00:16:15 +0000
Message-ID: <93367.c661476689@nixpkgs.nixlore.dev>
In-Reply-To: <93367@nixpkgs.nixlore.dev>
References: <93367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93367#issuecomment-661476689
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what you mean by "only using ffmpeg" but this is basically just to unbreak the derivation after gstreamer was marked as broken.

I'm not intimate with the inner workings of how gstreamer ties with the browser, but all my daily activities with the browser still work fine.
