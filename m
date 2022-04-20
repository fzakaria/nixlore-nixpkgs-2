From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Wed, 20 Apr 2022 22:14:51 +0000
Message-ID: <168012.c1104511719@nixpkgs.nixlore.dev>
In-Reply-To: <168012@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#issuecomment-1104511719
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhmm, regarding the failed *EditorConfig* check: It's complaining about "30: Trailing whitespace" in the markdown file of the release notes.

The thing is that plain markdown (and Pandoc markdown as well) uses trailing whitespace to enforce a line break, I did that deliberately to have a line break within a bullet point for better readability. So isn't that actually the point of doing so?!?
