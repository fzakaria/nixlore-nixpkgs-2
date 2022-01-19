From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: Refactor install process with autoPatchelfHook
Date: Wed, 19 Jan 2022 17:50:54 +0000
Message-ID: <154295.c1016716338@nixpkgs.nixlore.dev>
In-Reply-To: <154295@nixpkgs.nixlore.dev>
References: <154295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154295#issuecomment-1016716338
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler You could add some tests referencing `mathematica` to `mathematica.passthru.tests`, and then at least people who have access to the license can run those.
