From: "bhankas" <bhankas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Fri, 29 Oct 2021 10:46:15 +0000
Message-ID: <100057.c954643243@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#issuecomment-954643243
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a final fix for missing clock on Wayland? I am using 'fish' as my shell, with 'prgrams.fish.enable = true' already in config, and it hasn't made any difference. Running kwriteconfig5 command mentioned above hasn't worked either. The clock widget is there as far as I can tell, it just doesn't render correctly.
