From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-broker: use config files in /etc/dbus-1/
Date: Fri, 05 Aug 2022 16:32:30 +0000
Message-ID: <170888.c1206639239@nixpkgs.nixlore.dev>
In-Reply-To: <170888@nixpkgs.nixlore.dev>
References: <170888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170888#issuecomment-1206639239
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that was me and I think what I actually suggested was doing this in a systemd level override in the NixOS module, but honestly I don't have a strong preference either way, it just seemed like a good idea at a glance. Also, has anyone tried proposing a patch to make those defaults configurable upstream?
