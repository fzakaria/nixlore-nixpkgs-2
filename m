From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdr: 2.4.6 -> 2.4.7
Date: Sun, 16 May 2021 06:33:01 +0000
Message-ID: <123168.c841776376@nixpkgs.nixlore.dev>
In-Reply-To: <123168@nixpkgs.nixlore.dev>
References: <123168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123168#issuecomment-841776376
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the license as suggested, but now the editor config check failed for unknown reason. The marked broken packages uses an insecure libav, which we should ignore for this PR.
