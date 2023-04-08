From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pipewire: 0.3.67 -> 0.3.68
Date: Sat, 08 Apr 2023 20:17:19 +0000
Message-ID: <225022.c1500970132@nixpkgs.nixlore.dev>
In-Reply-To: <225022@nixpkgs.nixlore.dev>
References: <225022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225022#issuecomment-1500970132
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's the problem, but I had to revert this on my system - with GNOME 44, I don't get working sound with this version of pipewire, but everything's fine on 0.3.67 (no other changes, I only reverted the commit).
