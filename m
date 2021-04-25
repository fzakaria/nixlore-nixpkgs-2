From: "pkern" <pkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jitsi-meet: 1.0.4628 -> 1.0.4938
Date: Sun, 25 Apr 2021 15:15:14 +0000
Message-ID: <120583.c826340775@nixpkgs.nixlore.dev>
In-Reply-To: <120583@nixpkgs.nixlore.dev>
References: <120583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120583#issuecomment-826340775
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They don't seem to update in lockstep, however. So what's "latest" then? Latest `jitsi-meet_<number>` tag? Do we need to stick to a release?

Looking at an actual set of tagged stable releases according to GitHub (i.e. what shows as "latest release") I see 2.0.5765 with jitsi-meet 1.0.4900 (instead of .4938), jitsi-videobridge 2.1-478-gc6da57bd and jicofo 1.0-740. Presumably that'd be all to update?
