From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig: 2.13.93 -> 2.13.94
Date: Thu, 08 Jul 2021 19:01:32 +0000
Message-ID: <129675.r702405992@nixpkgs.nixlore.dev>
In-Reply-To: <129675@nixpkgs.nixlore.dev>
References: <129675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129675#pullrequestreview-702405992
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[Changes](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/compare/2.13.93...2.13.94) look okay.

Interesting commits:

- [Add support for XDG_DATA_DIRS](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/commit/6f27f42e6140030715075aa3bd3e5cc9e2fdc6f1)
  Looks like it was prompted by Guix people. https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/271

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
