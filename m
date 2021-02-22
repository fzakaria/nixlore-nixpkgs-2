From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 22 Feb 2021 15:38:03 +0000
Message-ID: <102547.c783462344@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-783462344
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable thing doesn't work for me. `pipewire` and `pipewire-pulse` both complain that they can't find configuration files and refuse to start up. I reverted to a previous generation because I didn't have a lot of time to figure out what was going wrong.
