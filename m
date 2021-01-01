From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 01 Jan 2021 11:31:02 +0000
Message-ID: <108041.c753305044@nixpkgs.nixlore.dev>
In-Reply-To: <108041@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#issuecomment-753305044
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding x86_64-linux, it seems that all failing packages are broken upstream (except koboredux, which needs manually-provided files).

Regarding x86_64-darwin, looking at the log seems that there are also packages broken upstream.
