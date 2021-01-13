From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ofono: load configuration from outside the nix store
Date: Wed, 13 Jan 2021 09:18:21 +0000
Message-ID: <109109.c759316962@nixpkgs.nixlore.dev>
In-Reply-To: <109109@nixpkgs.nixlore.dev>
References: <109109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109109#issuecomment-759316962
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to work fine without configuration: `sudo ofonod -n -d`
