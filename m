From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The smartdns module should not write files to /etc
Date: Mon, 16 Aug 2021 09:57:31 +0000
Message-ID: <134303.c899381502@nixpkgs.nixlore.dev>
In-Reply-To: <134303@nixpkgs.nixlore.dev>
References: <134303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134303#issuecomment-899381502
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A side note that's not relevant to this issue:
I don't know why is there a "bindPort" option when its functionality is already covered by the settings option. Maybe we should deprecate it and eventually remove it.
