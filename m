From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: remove fod usage
Date: Tue, 23 May 2023 11:14:03 +0000
Message-ID: <222187.c1559085372@nixpkgs.nixlore.dev>
In-Reply-To: <222187@nixpkgs.nixlore.dev>
References: <222187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222187#issuecomment-1559085372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should just merge this, since it is a micro optimization which has little to no impact if rebuild but makes doing overlays unnecessarily harder.
