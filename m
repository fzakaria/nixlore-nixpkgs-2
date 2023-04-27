From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-full: fix build on darwin
Date: Thu, 27 Apr 2023 23:53:03 +0000
Message-ID: <228614.r1405053109@nixpkgs.nixlore.dev>
In-Reply-To: <228614@nixpkgs.nixlore.dev>
References: <228614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228614#pullrequestreview-1405053109
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can this be moved above `preConfigure`? this is kind of in the middle of the pre|post hooks
