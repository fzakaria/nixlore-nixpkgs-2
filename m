From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: add wrapGAppsHook fixing open/save GUI
Date: Sun, 28 Nov 2021 08:59:15 +0000
Message-ID: <147592.c981048656@nixpkgs.nixlore.dev>
In-Reply-To: <147592@nixpkgs.nixlore.dev>
References: <147592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147592#issuecomment-981048656
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I can't reproduce it, given @jtojnar's explanation and the error you get @ckiee, I'd say it's reasonable to merge.

@ckiee would you mind checking whether it's also an issue on 21.11? If that's the case, we should also backport.
