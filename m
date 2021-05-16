From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.5.3 -> 2021.5.4
Date: Sun, 16 May 2021 15:30:09 +0000
Message-ID: <123056.c841832950@nixpkgs.nixlore.dev>
In-Reply-To: <123056@nixpkgs.nixlore.dev>
References: <123056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123056#issuecomment-841832950
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was playing around with the terminals in VScodium. Their implementation is somehow limited in the amount of lines you can scroll back by default (unlike gnome-terminal which is set to 10 k lines in NixOS).

After a reboot I can't reproduce the failure (around `mobile_app/test_webhook.py`) on a Raspberry Pi 4.
