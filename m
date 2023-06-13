From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Services keep running after main process exit
Date: Tue, 13 Jun 2023 17:37:36 +0000
Message-ID: <237591.c1589749214@nixpkgs.nixlore.dev>
In-Reply-To: <237591@nixpkgs.nixlore.dev>
References: <237591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237591#issuecomment-1589749214
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, so this seems to be a systemd regression. Can you try to reproduce it on Fedora and open an issue upstream?
