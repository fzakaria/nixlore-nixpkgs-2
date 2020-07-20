From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio USB adapter does not work with pulseaudio
Date: Mon, 20 Jul 2020 08:38:26 +0000
Message-ID: <93335.c660888916@nixpkgs.nixlore.dev>
In-Reply-To: <93335@nixpkgs.nixlore.dev>
References: <93335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93335#issuecomment-660888916
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you inspect the kernel logs to see if there's anything interesting? `journalctl -k`
