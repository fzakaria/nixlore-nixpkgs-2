From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nheko: 0.7.2 -> 0.8.0
Date: Fri, 22 Jan 2021 08:19:49 +0000
Message-ID: <110269.c765226718@nixpkgs.nixlore.dev>
In-Reply-To: <110269@nixpkgs.nixlore.dev>
References: <110269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110269#issuecomment-765226718
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on enabling the voip support. I tried adding gstreamer and the recommended plugins (base, good, bad) but it's still missing something: the embedded video player is not working and call don't start.
