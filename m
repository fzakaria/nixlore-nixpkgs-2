From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn: split tunneling doesn't work, mullvad-exclude fails with "Cannot set the cgroup", "Permission denied"
Date: Tue, 07 Jun 2022 06:38:27 +0000
Message-ID: <176603.c1148256207@nixpkgs.nixlore.dev>
In-Reply-To: <176603@nixpkgs.nixlore.dev>
References: <176603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176603#issuecomment-1148256207
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a wrapper in my config which fixes this issue, and I can share it with you if. I unfortunately don't really know how to include it in the mullvad derivation itself, as it is NixOS-specific.
