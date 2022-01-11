From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: init at 3.5.0
Date: Tue, 11 Jan 2022 15:18:29 +0000
Message-ID: <154058.c1010065940@nixpkgs.nixlore.dev>
In-Reply-To: <154058@nixpkgs.nixlore.dev>
References: <154058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154058#issuecomment-1010065940
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is happening on a normal x86_64-linux computer

Understood. Thanks, I'll try to reproduce.

> The tts versions fails to build for me

@legendofmiracles Just to verify: the `blightmud` package without TTS support builds OK for you? It's strictly `blightmud-tts` that's failing?
