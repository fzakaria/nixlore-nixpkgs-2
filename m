From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 13:16:18 +0000
Message-ID: <251115.c1691656808@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691656808
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no preference about this here. I am just thinking about the combinatorial explosion.

Why the upstream call that "experimental" to begin with? If such experimental functionality is not api-unstable and not dangerous (on the sense of "too sensitive code, expect buffer overflows"), then I believe there is nothing bad in enabling it by default.
