From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us 5.6.13632.0328 -> 5.6.16775.0418
Date: Thu, 22 Apr 2021 16:52:59 +0000
Message-ID: <120032.c825014114@nixpkgs.nixlore.dev>
In-Reply-To: <120032@nixpkgs.nixlore.dev>
References: <120032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120032#issuecomment-825014114
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Update: Yesterday I submitted a ticket with Zoom. The tar file has now been fixed, and I have verified that upgrading via the tar works again.

Thanks for the update. Using the tarball again in https://github.com/NixOS/nixpkgs/pull/120243 - targeting `master` and in https://github.com/NixOS/nixpkgs/pull/120242 a backport + fix for the stable channel.
