From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: honor search domains in `.network` configs
Date: Fri, 22 Jul 2022 09:50:10 +0000
Message-ID: <177448.c1192392572@nixpkgs.nixlore.dev>
In-Reply-To: <177448@nixpkgs.nixlore.dev>
References: <177448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177448#issuecomment-1192392572
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perfectly valid to ask :) I agree that the setting in resolved.conf _should_ result in the behaviour you want. I think we should work out why that isn't the case before working around it, maybe by asking upstream.
