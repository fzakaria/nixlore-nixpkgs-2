From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sigrok: multiple updates and minor refactoring
Date: Sun, 14 Aug 2022 15:40:36 +0000
Message-ID: <186604.c1214402879@nixpkgs.nixlore.dev>
In-Reply-To: <186604@nixpkgs.nixlore.dev>
References: <186604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186604#issuecomment-1214402879
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is the udev rules a separate package? Why not install them in the existing libsigrok package?
