From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud connection issues
Date: Thu, 01 Jul 2021 06:41:19 +0000
Message-ID: <127375.c871969219@nixpkgs.nixlore.dev>
In-Reply-To: <127375@nixpkgs.nixlore.dev>
References: <127375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127375#issuecomment-871969219
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, current status with the /run patch merged yesterday, everything is working! The claim command correctly detects the user and restarts the service.
