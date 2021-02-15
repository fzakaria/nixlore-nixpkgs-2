From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 15 Feb 2021 08:48:23 +0000
Message-ID: <102547.c779062546@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-779062546
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found an issue I haven't seen discussed here - apps built from AppImages.

An example being rambox-pro, they seem to completely ignore the PipeWire implementation and play through my inbuilt laptop speakers. I've changed the outputs from GNOME sound manager to my headset but they're being ignored.

Anyone have any ideas on this one? Would love to get this working properly.

P.S. Yes, I have JACK disabled so it's not that causing problems!
