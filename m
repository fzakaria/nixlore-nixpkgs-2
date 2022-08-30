From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.moto: disable failing tests after werkzeug update
Date: Tue, 30 Aug 2022 13:05:52 +0000
Message-ID: <188962.c1231641374@nixpkgs.nixlore.dev>
In-Reply-To: <188962@nixpkgs.nixlore.dev>
References: <188962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188962#issuecomment-1231641374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downgrading werkzeug (et al) is probably the only reasonable course of action here.
