From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Thu, 27 Aug 2020 10:40:47 +0000
Message-ID: <96083.c681869965@nixpkgs.nixlore.dev>
In-Reply-To: <96083@nixpkgs.nixlore.dev>
References: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083#issuecomment-681869965
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's been broken on unstable for a couple of weeks.

I'll see if I can bisect it sometime in the next couple of days.
