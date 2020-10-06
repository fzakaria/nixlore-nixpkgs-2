From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't enable modules for excludePackages
Date: Tue, 06 Oct 2020 05:26:54 +0000
Message-ID: <98510.c704035778@nixpkgs.nixlore.dev>
In-Reply-To: <98510@nixpkgs.nixlore.dev>
References: <98510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98510#issuecomment-704035778
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backported in 3c4e4be5147c9248a849e1dc289c94dd364e48f8
Thanks a lot for this, it feels elegant in that the user doesn't have to care about the silly fact that not everything can be installed with `environment.systemPackages`
