From: "istepaniuk" <istepaniuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mixxx not detecting JACK as an audio backend when PipeWire with JACK emulation is running
Date: Fri, 13 Jan 2023 21:16:04 +0000
Message-ID: <157529.c1382399184@nixpkgs.nixlore.dev>
In-Reply-To: <157529@nixpkgs.nixlore.dev>
References: <157529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157529#issuecomment-1382399184
X-GitHub-Login: istepaniuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me.

Not sure about the PR, but mixxx 2.3.3 on Debian testing has Jack support and works out of the box with PipeWire (running it with `pw-jack mixxx`)
