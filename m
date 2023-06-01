From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules/virtualisation: improve podman systemd units
Date: Thu, 01 Jun 2023 11:50:44 +0000
Message-ID: <229880.c1571905250@nixpkgs.nixlore.dev>
In-Reply-To: <229880@nixpkgs.nixlore.dev>
References: <229880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229880#issuecomment-1571905250
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like a breaking change, so I think it should at least be in the release notes. Is this something that container images already have to deal with in general, or was that nginx example a bit of a fluke?
I have no sense of what's normal or expected with regard to these special files.
