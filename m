From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grafana: fix systemd unit
Date: Sat, 23 Oct 2021 11:26:35 +0000
Message-ID: <141187.c950138148@nixpkgs.nixlore.dev>
In-Reply-To: <141187@nixpkgs.nixlore.dev>
References: <141187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141187#issuecomment-950138148
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why you didn't remove the `SystemCallFilter` settings even though these were removed upstream @erdnaxe ? :)
