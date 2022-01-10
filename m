From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx module: fix reload on config change
Date: Mon, 10 Jan 2022 09:28:36 +0000
Message-ID: <153300.c1008685077@nixpkgs.nixlore.dev>
In-Reply-To: <153300@nixpkgs.nixlore.dev>
References: <153300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153300#issuecomment-1008685077
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh :facepalm: 

I was under the impression that RestartTriggers was a systemd feature, watching those paths. It would have been better to name them NixOSRestartTriggers...

Thanks for explaining
