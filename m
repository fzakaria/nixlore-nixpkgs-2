From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydra_unstable: 2022-05-03 -> 2022-06-16
Date: Thu, 16 Jun 2022 16:25:45 +0000
Message-ID: <177884.c1157875793@nixpkgs.nixlore.dev>
In-Reply-To: <177884@nixpkgs.nixlore.dev>
References: <177884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177884#issuecomment-1157875793
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you also apply https://github.com/NixOS/hydra/pull/1215? Been running with that and it fixes scmdiff.

Also, hydra's been failing on hydra (heh) for a while due to timeouts, good to see that ofborg is at least happy now!

(I'm afraid hydra will keep timing out though 😞 )
