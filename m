From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] picamera: init at 1.13
Date: Sat, 22 Aug 2020 21:00:36 +0000
Message-ID: <96028.c678693978@nixpkgs.nixlore.dev>
In-Reply-To: <96028@nixpkgs.nixlore.dev>
References: <96028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96028#issuecomment-678693978
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this doesn't build for generic arm64 (https://github.com/raspberrypi/userland/blob/master/CMakeLists.txt#L12), so I'll close this for now, but someone can feel free to reopen this PR if they think it's still useful
