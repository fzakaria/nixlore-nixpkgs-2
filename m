From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graylog: 3.3.9 -> 4.0.1
Date: Wed, 02 Dec 2020 20:35:22 +0000
Message-ID: <105645.c737480232@nixpkgs.nixlore.dev>
In-Reply-To: <105645@nixpkgs.nixlore.dev>
References: <105645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105645#issuecomment-737480232
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fadenb first of all, thanks a lot for your efforts regarding `graylog` in `nixpkgs`!

Does `graylog` intend to keep 3.x active for a noticeable amount of time? If that's the case we could rename `graylog` to `graylog_3` and add 4.x if people are interested.

cc @ryantm I'm wondering if `nixpkgs-update` should be able to detect licensing changes as well.
