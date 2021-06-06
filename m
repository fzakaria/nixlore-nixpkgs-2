From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: move executables to bin output
Date: Sun, 06 Jun 2021 18:46:15 +0000
Message-ID: <125895.c855443772@nixpkgs.nixlore.dev>
In-Reply-To: <125895@nixpkgs.nixlore.dev>
References: <125895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125895#issuecomment-855443772
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, looking at the change, it was like this since 2016:

https://github.com/NixOS/nixpkgs/commit/584d884bd7010fb6a990978dec03a4ffe22d2fba

Originally implemented incorrectly in https://github.com/NixOS/nixpkgs/commit/6a64edfa0e38b599ee15f7582d3dbe62b2b884af.
