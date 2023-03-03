From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Connman module does not work
Date: Fri, 03 Mar 2023 10:00:11 +0000
Message-ID: <199753.c1453269728@nixpkgs.nixlore.dev>
In-Reply-To: <199753@nixpkgs.nixlore.dev>
References: <199753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199753#issuecomment-1453269728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kwshi apologies in advance, but I tried and now it is working!

1. No error message about wpa_supplicant;
2. Nothing on the systemd log worth of notice.
3. Error /net/connman/technology/wifi: Not supported.
4. Touching and rebooting worked!
