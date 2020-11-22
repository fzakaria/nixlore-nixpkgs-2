From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Sun, 22 Nov 2020 20:06:32 +0000
Message-ID: <89542.c731839277@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-731839277
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@con-f-use: Weird. It works for me on NixOS 20.09. Either we need to dig into config specifics, or there is some state somewhere that breaks it. (FYI, I think this issue was fixed for me on nixos-20.03 just by upgrading, and just now I upgraded to nixos-20.09 and it still works. I didn't reset or wipe any state that I remember.)
