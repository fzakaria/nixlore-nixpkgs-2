From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.2.4 -> 2.2.5
Date: Sun, 21 Feb 2021 23:12:48 +0000
Message-ID: <113930.r594893055@nixpkgs.nixlore.dev>
In-Reply-To: <113930@nixpkgs.nixlore.dev>
References: <113930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113930#pullrequestreview-594893055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The assets don't build on darwin due to the usage of autoPatchelfHook. Can you mark it linux only?
