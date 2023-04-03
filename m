From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_23: drop deprecated k3s version
Date: Mon, 03 Apr 2023 15:19:50 +0000
Message-ID: <224478.c1494524022@nixpkgs.nixlore.dev>
In-Reply-To: <224478@nixpkgs.nixlore.dev>
References: <224478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224478#issuecomment-1494524022
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to eval because something still references the removed files. Can you check?
