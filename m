From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wireplumber: start wireplumber after xdg-deskop-portal if enabled
Date: Thu, 20 Apr 2023 13:43:39 +0000
Message-ID: <227257.c1516354623@nixpkgs.nixlore.dev>
In-Reply-To: <227257@nixpkgs.nixlore.dev>
References: <227257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227257#issuecomment-1516354623
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't really need the portal to _start_, the portal is basically used for screen capture access for apps and not much else.
