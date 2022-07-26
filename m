From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thunderbird*: 102.0.2 -> 102.0.3
Date: Tue, 26 Jul 2022 09:42:06 +0000
Message-ID: <182942.c1195256453@nixpkgs.nixlore.dev>
In-Reply-To: <182942@nixpkgs.nixlore.dev>
References: <182942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182942#issuecomment-1195256453
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, when I stopped 102.0.3 -bin and started compiled 102.0.3, for some reason it defaulted to some empty profile (a fresh one maybe).  So then I ran once with `-P` to choose the one I've been using, and that sticks.  Maybe this one-time glitch was unrelated to the update 🤷🏽
