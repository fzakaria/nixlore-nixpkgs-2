From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Fri, 07 Apr 2023 20:01:29 +0000
Message-ID: <223729.c1500598970@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1500598970
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it looks like upstream just flat out doesn't support what we're doing anymore: https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/20069

I have a cursed idea though...
