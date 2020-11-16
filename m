From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: update deps needed by upstream
Date: Mon, 16 Nov 2020 00:02:53 +0000
Message-ID: <103461.c727661442@nixpkgs.nixlore.dev>
In-Reply-To: <103461@nixpkgs.nixlore.dev>
References: <103461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103461#issuecomment-727661442
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuelgrf As explained in the comments of your review I kept the fetchSubmodules since the current repository already used submodules in some cases and we might introduce more in the future.
Is there anything else I need to change before merging this?
