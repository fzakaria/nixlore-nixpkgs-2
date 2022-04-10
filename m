From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openconnect: Add NixOS module for declarative OpenConnect VPNs
Date: Sun, 10 Apr 2022 12:21:10 +0000
Message-ID: <165883.c1094260860@nixpkgs.nixlore.dev>
In-Reply-To: <165883@nixpkgs.nixlore.dev>
References: <165883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165883#issuecomment-1094260860
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: Even the relatively few hardening flags I've added broke my VPN after about 5 minutes of continuous operation. I've only put in ProtectHome now to stay on the safe side.
