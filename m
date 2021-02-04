From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gpaste: 3.38.4 -> 3.38.5
Date: Thu, 04 Feb 2021 17:19:33 +0000
Message-ID: <111915.r583631653@nixpkgs.nixlore.dev>
In-Reply-To: <111915@nixpkgs.nixlore.dev>
References: <111915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111915#pullrequestreview-583631653
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I built this on my system successfully but it does not run. 

I run it by typing `gpaste-client` in a terminal window. It results in:

`(/run/current-system/sw/bin/gpaste-client:18540): GPaste-CRITICAL **: 18:17:09.377: Error calling StartServiceByName for org.gnome.GPaste: Unit org.gnome.GPaste.service not found.`
