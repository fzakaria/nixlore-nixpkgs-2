From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mosquitto: add bind_interface listener option, fix assertion messages
Date: Tue, 21 Mar 2023 06:08:46 +0000
Message-ID: <172983.c1477329906@nixpkgs.nixlore.dev>
In-Reply-To: <172983@nixpkgs.nixlore.dev>
References: <172983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172983#issuecomment-1477329906
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally tested this in my local setup and it does appear as though mosquitto is binding just to the interface specified. Thanks!
