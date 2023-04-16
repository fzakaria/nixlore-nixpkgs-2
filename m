From: "maltejur" <maltejur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-screenaudio: init at 1.8.0
Date: Sun, 16 Apr 2023 20:43:18 +0000
Message-ID: <199379.c1510481316@nixpkgs.nixlore.dev>
In-Reply-To: <199379@nixpkgs.nixlore.dev>
References: <199379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199379#issuecomment-1510481316
X-GitHub-Login: maltejur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to differ from distro to distro depending on how QtWebEngine/Chromium is compiled, but I think sometimes pipewire-pulse is still needed. If that doesn't work let me know, I could try to spin up a nixos vm and maybe find another fix.
