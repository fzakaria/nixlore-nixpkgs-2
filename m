From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 13.8.5 -> 13.9.4
Date: Sat, 20 Mar 2021 04:57:41 +0000
Message-ID: <116798.c803249503@nixpkgs.nixlore.dev>
In-Reply-To: <116798@nixpkgs.nixlore.dev>
References: <116798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116798#issuecomment-803249503
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's actually hold off on this for a bit. I'm seeing very strange incidents where `puma` terminates once every twelve hours. I'll need to sort out what is going on here.
