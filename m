From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spyder: mark as broken
Date: Tue, 27 Apr 2021 15:14:30 +0000
Message-ID: <120868.c827689263@nixpkgs.nixlore.dev>
In-Reply-To: <120868@nixpkgs.nixlore.dev>
References: <120868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120868#issuecomment-827689263
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So spyder has been updated twice with a missing dependency that we don't even have in nixpkgs yet (the textdistance dependency was introduced in 4.2.1)?  These mass-updates are getting a bit out of hand..

Could you package textdistance instead of marking spyder broken?
