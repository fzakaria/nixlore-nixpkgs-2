From: "vroad" <vroad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Add fakechroot to fakeRootCommands
Date: Sat, 04 Dec 2021 02:00:46 +0000
Message-ID: <148363.c985945791@nixpkgs.nixlore.dev>
In-Reply-To: <148363@nixpkgs.nixlore.dev>
References: <148363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148363#issuecomment-985945791
X-GitHub-Login: vroad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @utdemir Unfortunately I don't know much about fakeroot or fakechroot either, I tried fakeroot for the first time in my previous PR just because it was exactly what I have been looking for. fakeroot solved file owner issue without requiring heavyweight solutions like launching virtual machines.
