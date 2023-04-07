From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: Set up XDG Base Directory environment variables
Date: Fri, 07 Apr 2023 09:06:28 +0000
Message-ID: <224525.c1500097135@nixpkgs.nixlore.dev>
In-Reply-To: <224525@nixpkgs.nixlore.dev>
References: <224525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224525#issuecomment-1500097135
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They are non-compliant in that they do not use the implicit default values as described in the [basedir spec](https://specifications.freedesktop.org/basedir-spec/basedir-spec-latest.html). Maybe we could call them “partially compliant” but I felt that was long enough and it sounds a bit like “partially pregnant”.
