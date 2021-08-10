From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Tue, 10 Aug 2021 10:34:09 +0000
Message-ID: <102547.c895919113@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-895919113
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the equivalent of `pactl set-sink-volume @DEFAULT_SINK@ +5%`? The wiki says

> The pactl functionality is superseded in PipeWire with the native pw-cli, pw-mon and pw-top CLI tools. 

but elsewhere on the 'net it seems people are suggesting to keep on using `pactl`.
