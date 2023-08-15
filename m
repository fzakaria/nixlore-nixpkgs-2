From: "Antiarchitect" <Antiarchitect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: 115.0.5790.170 rendering issues
Date: Tue, 15 Aug 2023 19:43:30 +0000
Message-ID: <249325.c1679502426@nixpkgs.nixlore.dev>
In-Reply-To: <249325@nixpkgs.nixlore.dev>
References: <249325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249325#issuecomment-1679502426
X-GitHub-Login: Antiarchitect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@networkException Thank you so much! Removing GPUCache also helped me with Google Chrome. In my case it was stored in `~/.config/google-chrome/Default/GPUCache/`
