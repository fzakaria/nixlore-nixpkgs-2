From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Wed, 07 Jul 2021 19:41:45 +0000
Message-ID: <102547.c875880415@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-875880415
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice if a system-wide service option is provided by the `services.pipewire` module.

Shouldn't it be that home-manager provides the user one and NixOS the system one? Maybe we can just provide some sort of warning that the system own is probably what one wants.
