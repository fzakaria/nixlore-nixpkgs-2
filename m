From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-desktop: set dbus default for firefox
Date: Thu, 27 May 2021 04:18:45 +0000
Message-ID: <123777.c849306742@nixpkgs.nixlore.dev>
In-Reply-To: <123777@nixpkgs.nixlore.dev>
References: <123777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123777#issuecomment-849306742
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any downside in having `MOZ_DBUS_REMOTE=1` always? Like what if that was added to the firefox wrapper, rather than the element wrapper?
