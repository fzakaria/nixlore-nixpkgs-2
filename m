From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add dgoss
Date: Sat, 15 May 2021 10:52:34 +0000
Message-ID: <121929.c841639133@nixpkgs.nixlore.dev>
In-Reply-To: <121929@nixpkgs.nixlore.dev>
References: <121929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121929#issuecomment-841639133
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

goss is commonly used on its own in containers and other environments where you'd want minimal dependencies so I'm more inclined to package them separately rather than have people use overlays on goss to remove them
