From: "karthikiyengar" <karthikiyengar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .xprofile is being sourced twice
Date: Fri, 11 Jun 2021 13:01:33 +0000
Message-ID: <119513.c859565354@nixpkgs.nixlore.dev>
In-Reply-To: <119513@nixpkgs.nixlore.dev>
References: <119513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119513#issuecomment-859565354
X-GitHub-Login: karthikiyengar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just upgraded to 21.05 again and it looks like the problem still exists. As a temporary workaround, I have discontinued using `.xprofile` and I call my startup script from Xmonad.
