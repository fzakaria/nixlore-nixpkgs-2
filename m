From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run vm from a folder with a too long PATH (max 85 chars)???
Date: Tue, 26 Apr 2022 14:13:13 +0000
Message-ID: <97312.c1109849785@nixpkgs.nixlore.dev>
In-Reply-To: <97312@nixpkgs.nixlore.dev>
References: <97312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97312#issuecomment-1109849785
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried again on a freshly upgraded system (unstable), and now I don't see this bug anymore (at least not with a url as long as `/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa`). I don't know what solved this issue, but I guess I can close it for now.
