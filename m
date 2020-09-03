From: "Magicloud" <Magicloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 6.1.10 -> 6.1.12
Date: Thu, 03 Sep 2020 05:54:54 +0000
Message-ID: <94594.c686271082@nixpkgs.nixlore.dev>
In-Reply-To: <94594@nixpkgs.nixlore.dev>
References: <94594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94594#issuecomment-686271082
X-GitHub-Login: Magicloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, not sure if there is something else I need to do. I cannot build this on my minimal NixOS. `VBOX_WITH_CLOUD_NET` led to building CloudGateway.cpp which does not exist.
