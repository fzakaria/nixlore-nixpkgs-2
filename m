From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa: Device select Vulkan layer appears to be missing
Date: Thu, 24 Mar 2022 20:37:09 +0000
Message-ID: <165616.c1078227994@nixpkgs.nixlore.dev>
In-Reply-To: <165616@nixpkgs.nixlore.dev>
References: <165616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165616#issuecomment-1078227994
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed `vulkan-tools` via my configuration and not `nix-shell -p` and it does seem to work - here's the output: https://termbin.com/bsio

Not really sure why `nix-shell -p` is so different.
