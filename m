From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: #127693
Date: Tue, 10 Aug 2021 15:01:02 +0000
Message-ID: <127711.c896104154@nixpkgs.nixlore.dev>
In-Reply-To: <127711@nixpkgs.nixlore.dev>
References: <127711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127711#issuecomment-896104154
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe a build-time assertion on the nvidia package would also do it, as long as it doesn't silently fail as before.
