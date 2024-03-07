From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma/wayland: ssh-add: Could not open a connection to your authentication agent.
Date: Thu, 07 Mar 2024 14:09:38 +0000
Message-ID: <122865.c1983584210@nixpkgs.nixlore.dev>
In-Reply-To: <122865@nixpkgs.nixlore.dev>
References: <122865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122865#issuecomment-1983584210
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and do you have `programs.ssh.startAgent = true;`  in your nixos configuration?
