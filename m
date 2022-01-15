From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xiphos: code refactor
Date: Sat, 15 Jan 2022 01:29:06 +0000
Message-ID: <154899.c1013574264@nixpkgs.nixlore.dev>
In-Reply-To: <154899@nixpkgs.nixlore.dev>
References: <154899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154899#issuecomment-1013574264
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to see that this is still maintained! However, I must inform you that this package is marked for removal because it depends on both Python 2 and Gtk2, which are end of life. Unless you see a way around it, this will be removed as part of my `libglade` removal.
