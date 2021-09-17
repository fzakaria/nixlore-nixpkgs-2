From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 21.03.21 -> 21.09.20 and clarify license
Date: Fri, 17 Sep 2021 12:03:17 +0000
Message-ID: <138015.c921742768@nixpkgs.nixlore.dev>
In-Reply-To: <138015@nixpkgs.nixlore.dev>
References: <138015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138015#issuecomment-921742768
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you are right; it tries to execute melt-7 which does not exist; https://github.com/woffs/nixpkgs/commit/9a6e971b25ce45bd037a651a99fbb50b6599047f would fix that
