From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig_0_11: init
Date: Sat, 05 Aug 2023 14:10:58 +0000
Message-ID: <247259.c1666516664@nixpkgs.nixlore.dev>
In-Reply-To: <247259@nixpkgs.nixlore.dev>
References: <247259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247259#issuecomment-1666516664
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the update of default version since it was breaking too many packages due to the removal of `standardReleaseOptions`, this should be good to review now
