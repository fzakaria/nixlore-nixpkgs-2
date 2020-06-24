From: "yugawara" <yugawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH won't work after sleep by inactivity in GNOME sessions
Date: Wed, 24 Jun 2020 05:58:27 +0000
Message-ID: <91351.c648608138@nixpkgs.nixlore.dev>
In-Reply-To: <91351@nixpkgs.nixlore.dev>
References: <91351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91351#issuecomment-648608138
X-GitHub-Login: yugawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I need to make sure my point was made clear.

No matter why this sleep-after-20-minutes happens, the SSH service should not go into the broken state after being woken up.
