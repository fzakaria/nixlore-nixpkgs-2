From: "catap" <catap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prl-tools: 12.2.1-41615 -> 17.1.4-51567
Date: Sat, 09 Jul 2022 12:36:00 +0000
Message-ID: <179582.c1179536402@nixpkgs.nixlore.dev>
In-Reply-To: <179582@nixpkgs.nixlore.dev>
References: <179582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179582#issuecomment-1179536402
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@negz, @wegank can I ask you to check one more time?

Right now it keeps `prltimesync` running and also printers should work.

The only error / missed part that I found is: ` Error: prlusmd account manager error when find sessions type: can't open dir` but I have no idea how `prlusmd` should be used in terms of NixOS, do you?
