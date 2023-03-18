From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prowlarr: not working correctly without user
Date: Sat, 18 Mar 2023 12:13:40 +0000
Message-ID: <155475.c1474833155@nixpkgs.nixlore.dev>
In-Reply-To: <155475@nixpkgs.nixlore.dev>
References: <155475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155475#issuecomment-1474833155
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It definitely does happen on nixos-unstable, though indeed inconsistently - I only faced this issue after my server's last monthly upgrade, though Prowlarr had been running just fine for months!

Got it. Feel free to create a PR, should be easy enough to add this to NixOS module. You should be able to test it with your server as well. Else, I'll do it sometime in the coming days hopefully :slightly_smiling_face:
