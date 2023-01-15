From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Sun, 15 Jan 2023 03:23:53 +0000
Message-ID: <204924.r1249108528@nixpkgs.nixlore.dev>
In-Reply-To: <204924@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#pullrequestreview-1249108528
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you add `passthru.updateScript = nix-update-script { };`?
