From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adopt some chiptune (gnidorah's) packages
Date: Mon, 14 Jun 2021 12:23:28 +0000
Message-ID: <126599.c860641642@nixpkgs.nixlore.dev>
In-Reply-To: <126599@nixpkgs.nixlore.dev>
References: <126599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126599#issuecomment-860641642
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we fetchpatch the patches?

The patches for {opl3,opn2}bankeditor are custom-written and too incomplete for upstream to accept, so I didn't bother with submitting them. I made an issue on their repo so they can fix it. Would you prefer if I slimmed them down for us or should I just drop them altogether? I don't think I'll be able to make them upstream-compatible this week.
