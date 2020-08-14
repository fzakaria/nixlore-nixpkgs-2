From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad-vpn 2020.5 broken
Date: Fri, 14 Aug 2020 22:45:31 +0000
Message-ID: <91923.c674300939@nixpkgs.nixlore.dev>
In-Reply-To: <91923@nixpkgs.nixlore.dev>
References: <91923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91923#issuecomment-674300939
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While enabling `networking.iproute2.enable = true;` seems to fix the issue with OpenVPN but it's still not working for me when I try to use Wireguard.
