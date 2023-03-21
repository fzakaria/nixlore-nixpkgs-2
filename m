From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox fails to load cursors on Wayland
Date: Tue, 21 Mar 2023 12:42:18 +0000
Message-ID: <207339.c1477772967@nixpkgs.nixlore.dev>
In-Reply-To: <207339@nixpkgs.nixlore.dev>
References: <207339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207339#issuecomment-1477772967
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running firefox as `XDG_DATA_DIRS=~/.local/share firefox` fixed the issue for me 
![image](https://user-images.githubusercontent.com/686076/226609110-bda6d818-aa5c-4bb1-b526-ee6b4ffc1b83.png)
