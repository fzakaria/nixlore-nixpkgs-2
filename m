From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Fri, 28 Jan 2022 03:43:03 +0000
Message-ID: <102547.c1023858186@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1023858186
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

afaik alsalib code section: https://github.com/alsa-project/alsa-lib/blob/3dbe072d8deba7c11f6e766ef80c0e50a69447d0/src/control/control.c#L1441-L1467
It seems it only supports keys `comment`, `lib`, `open`.
