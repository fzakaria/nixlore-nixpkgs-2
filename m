From: "NULLx76" <NULLx76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-cursors: init at 0.2.0
Date: Mon, 17 Oct 2022 09:27:43 +0000
Message-ID: <195221.c1280558109@nixpkgs.nixlore.dev>
In-Reply-To: <195221@nixpkgs.nixlore.dev>
References: <195221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195221#issuecomment-1280558109
X-GitHub-Login: NULLx76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah didn't realize the package was that big, maybe splitting is indeed nice then. What would be the best way to split it do you think, by variant (latte, frappe, ...), by color, or just a separate package for each specific variant. Also when splitting it probably nice to namespace them like `pkgs.catpuccin-cursors.frappe-blue` or something like that right?
