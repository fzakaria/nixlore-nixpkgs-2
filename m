From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: expose conf / streamScript in passthru
Date: Mon, 22 Mar 2021 10:25:18 +0000
Message-ID: <116119.c803951584@nixpkgs.nixlore.dev>
In-Reply-To: <116119@nixpkgs.nixlore.dev>
References: <116119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116119#issuecomment-803951584
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably bake your solution into `streamLayeredImage` with a flag to enable it.
