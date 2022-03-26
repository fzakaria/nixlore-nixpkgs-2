From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant: 2022.3.5 -> 2022.3.6
Date: Sat, 26 Mar 2022 00:59:00 +0000
Message-ID: <165293.c1079540997@nixpkgs.nixlore.dev>
In-Reply-To: <165293@nixpkgs.nixlore.dev>
References: <165293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165293#issuecomment-1079540997
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failing tests are expat related and already on master. The expat version fixing these regressions is currently in staging-next. Nothing we can do about those until that is merged.
