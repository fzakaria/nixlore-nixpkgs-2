From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Fri, 13 Nov 2020 14:49:47 +0000
Message-ID: <103461.c726806410@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-726806410
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelgrf this should take care of that, although pcsx2 currently requires a specific fmt version. I'll think about removing this version check and simply ensuring major versions sync on upstream later.
