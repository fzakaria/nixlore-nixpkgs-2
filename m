From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: prefer shutting down over halting VM
Date: Sat, 31 Dec 2022 21:26:52 +0000
Message-ID: <208450.c1368282205@nixpkgs.nixlore.dev>
In-Reply-To: <208450@nixpkgs.nixlore.dev>
References: <208450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208450#issuecomment-1368282205
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you be opposed to making both changes, so the user can shut it down from both the QEMU console and without that sort of intervention?
