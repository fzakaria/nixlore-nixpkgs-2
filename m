From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding user-agent used by fetchurl
Date: Tue, 22 Sep 2020 12:01:59 +0000
Message-ID: <90034.c696676134@nixpkgs.nixlore.dev>
In-Reply-To: <90034@nixpkgs.nixlore.dev>
References: <90034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90034#issuecomment-696676134
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[replying to myself] obviously not. since then the two strings in `"--user-agent 'Mozilla 5.0'"` are considered a single argument given to curl :/
