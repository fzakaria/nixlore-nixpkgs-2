From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] libass 0.14.0 -> 0.15.0
Date: Thu, 05 Nov 2020 17:37:11 +0000
Message-ID: <101983.c722528699@nixpkgs.nixlore.dev>
In-Reply-To: <101983@nixpkgs.nixlore.dev>
References: <101983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101983#issuecomment-722528699
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The initial motivation for this change was the faster subtitle rendering that libass `0.15.0` provides compared to version `0.14.0`.
In addition to the initial motivation, as you mentioned, there is #102801 now which should be fixed by bumping libass to the current release.
