From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-connector: 3.0.2 -> 3.0.4
Date: Mon, 06 Mar 2023 20:44:29 +0000
Message-ID: <219327.c1456955400@nixpkgs.nixlore.dev>
In-Reply-To: <219327@nixpkgs.nixlore.dev>
References: <219327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219327#issuecomment-1456955400
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have the hardware to test the functionality but the diff LGTM. Create another commit named `yubihsm-connector: remove matthewcroughan from maintainers` and remove him from meta.maintainers, if that's fine by him. After that I can merge this.

cc. @MatthewCroughan
