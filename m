From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thunderbird crashes on startup if hardware acceleration is enabled
Date: Mon, 15 May 2023 00:41:47 +0000
Message-ID: <231347.c1547050409@nixpkgs.nixlore.dev>
In-Reply-To: <231347@nixpkgs.nixlore.dev>
References: <231347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231347#issuecomment-1547050409
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is Nvidia. I have the exact same issue on a hybrid device, where thunderbird and firefox esr will crash upon being launched with nvidia-offload.
