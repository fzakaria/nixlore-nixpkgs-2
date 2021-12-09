From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tailwindcss: init at 3.0.1
Date: Thu, 09 Dec 2021 12:41:33 +0000
Message-ID: <149839.c989816593@nixpkgs.nixlore.dev>
In-Reply-To: <149839@nixpkgs.nixlore.dev>
References: <149839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149839#issuecomment-989816593
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `pkgs/development/node-packages/generate.sh` seems to have also updated all the other node packages. I'm running nixpkgs-review on this PR now and I'm already seeing some failures due to the updates. Is there a way to add tailwindcss without updating all the other packages?
