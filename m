From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 16.29.0 -> 16.30.0, 18.15.0 -> 18.16.0, 19.7.0 -> 19.8.0, 20.0.0 -> 20.1.0
Date: Sat, 14 Jan 2023 14:15:30 +0000
Message-ID: <210690.c1382751241@nixpkgs.nixlore.dev>
In-Reply-To: <210690@nixpkgs.nixlore.dev>
References: <210690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210690#issuecomment-1382751241
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused about the removal of the pjsip patches as the derivation suggests it's still pjsip 2.12.1-based.

(on top of that it reminds me that not even pjsip 0.13.0 is safe these days #209500)
