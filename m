From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 253.3 -> 253.5
Date: Fri, 02 Jun 2023 17:48:39 +0000
Message-ID: <229610.c1574101068@nixpkgs.nixlore.dev>
In-Reply-To: <229610@nixpkgs.nixlore.dev>
References: <229610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229610#issuecomment-1574101068
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Argh I spoke too soon; after the update it doesn't boot anymore at least on UTM VM . Not sure what's up with that. 

Maybe the `UEFI` patch actually breaks Virtualisation.framework which would be ironic
