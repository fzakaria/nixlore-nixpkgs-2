From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Sat, 02 Sep 2023 17:30:37 +0000
Message-ID: <214840.c1703895535@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1703895535
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To what list?
> > It evaluates fine on master and 23.05. Are you sure your `pkgs` is recent enough for nextcloud27 because the error really seems like that isn't the case.
> 
> Sorry for reviving the thread then, I was trying to figure out if there was an open issue before opening my own, regarding the question yeah I am on 23.05, and yet I encounter that log message.

It seems highly likely you have a stale 23.05 or you are confusing the nixpkgs input in your situation.
