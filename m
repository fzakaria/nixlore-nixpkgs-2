From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/monado: init
Date: Mon, 18 Dec 2023 16:53:38 +0000
Message-ID: <245005.c1861044980@nixpkgs.nixlore.dev>
In-Reply-To: <245005@nixpkgs.nixlore.dev>
References: <245005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245005#issuecomment-1861044980
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I tried to make the test more precise by querying the active OpenXR runtime using `openxr_runtime_list` from `openxr-loader`, but for some reason I couldn't get it to detect Monado's socket properly~~

Edit: Got it working! :D
