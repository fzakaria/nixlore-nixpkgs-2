From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: enable more features
Date: Wed, 22 Sep 2021 04:37:21 +0000
Message-ID: <138641.c924576985@nixpkgs.nixlore.dev>
In-Reply-To: <138641@nixpkgs.nixlore.dev>
References: <138641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138641#issuecomment-924576985
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So... should I leave it as is or should I enable more options? One reason I did not change the base unbound is that changing it will cause a mass rebuild (since systemd depends on it).
