From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rage: fix macOS build
Date: Sun, 06 Dec 2020 16:07:28 +0000
Message-ID: <106051.c739523972@nixpkgs.nixlore.dev>
In-Reply-To: <106051@nixpkgs.nixlore.dev>
References: <106051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106051#issuecomment-739523972
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thanks! I'm curious why you prefer specifying the Darwin packages in all-packages instead of just passing darwin to the expression. Is it so you can override the two packages separately?
