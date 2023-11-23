From: "RMTT" <RMTT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Thu, 23 Nov 2023 06:54:48 +0000
Message-ID: <111852.c1823889829@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1823889829
X-GitHub-Login: RMTT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable iptables in docker daemon setting is the simplest workaround i think.
