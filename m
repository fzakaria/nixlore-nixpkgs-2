From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Fri, 29 Apr 2022 18:33:49 +0000
Message-ID: <161788.c1113605541@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1113605541
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had not thought about that before, I think that would be possible, but given how the generator is tied directly to calamares and the options that the user chooses, I'm not sure exactly what that would look like. Maybe like a function? but it would need to take around 17 input variables. I'll look into it though since that would definitely be useful
