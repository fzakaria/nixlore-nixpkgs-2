From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.packages.lenovo-legion: init at 2023-04-02-16-53-51
Date: Sat, 20 May 2023 07:45:58 +0000
Message-ID: <228506.c1555815056@nixpkgs.nixlore.dev>
In-Reply-To: <228506@nixpkgs.nixlore.dev>
References: <228506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228506#issuecomment-1555815056
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the best way forward is to drop the .desktop file for now since it's dangerous.

@johnfanv2 I'll open a issue upstream where we can discuss moving the priveliged parts out of the GUI.
