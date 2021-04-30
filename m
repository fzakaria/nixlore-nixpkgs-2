From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 05:29:17 +0000
Message-ID: <121151.c829848862@nixpkgs.nixlore.dev>
In-Reply-To: <121151@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#issuecomment-829848862
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's not working is seeing messages sent from KDeltaChat on the phone, but I guess you haven't implemented that yet?

Yes, there is no BCC-self setting on the Settings page yet. But overall, KDeltaChat is pre-alpha, there are many things missing and it sometimes segfaults on exit probably due to https://github.com/deltachat/deltachat-core-rust/issues/2280
