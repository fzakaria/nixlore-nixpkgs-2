From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morgen: 2.5.16 -> 2.6.3
Date: Tue, 10 Jan 2023 08:25:22 +0000
Message-ID: <206222.c1376892950@nixpkgs.nixlore.dev>
In-Reply-To: <206222@nixpkgs.nixlore.dev>
References: <206222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206222#issuecomment-1376892950
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@WolfangAukang `morgen` currently depends on `elecron_15` which is marked as insecure. I've opened a parallel PR to fix that (#206215) since it's an orthogonal change.

(sorry for the late reply, I lost track of your comment somehow)
