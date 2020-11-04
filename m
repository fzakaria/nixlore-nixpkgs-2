From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Wed, 04 Nov 2020 02:53:51 +0000
Message-ID: <102664.c721482943@nixpkgs.nixlore.dev>
In-Reply-To: <102664@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#issuecomment-721482943
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gnome-builder support would be cool 

I looked at the installed output and there's a plugin. But it assumes ABI is 3.38, so we'd need to add those dependencies.

As for the nixpkgs-review result, I can't reproduce
