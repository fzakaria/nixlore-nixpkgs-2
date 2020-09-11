From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mpd: Allow to configure a credentialsFile
Date: Fri, 11 Sep 2020 06:11:01 +0000
Message-ID: <95599.c690897567@nixpkgs.nixlore.dev>
In-Reply-To: <95599@nixpkgs.nixlore.dev>
References: <95599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95599#issuecomment-690897567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @Sohalt for the review. For the record, I was considering whether release notes should be updated, and I think the answer is no - there is no breaking change, facing users - it's only `/etc/mpd.conf` that's now used. If someone feels differently please ping me and I'll open a new PR.
