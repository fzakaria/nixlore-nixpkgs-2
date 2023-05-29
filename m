From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix build of some GUI apps when cudaSupport is enabled
Date: Mon, 29 May 2023 06:36:14 +0000
Message-ID: <234731.c1566631014@nixpkgs.nixlore.dev>
In-Reply-To: <234731@nixpkgs.nixlore.dev>
References: <234731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234731#issuecomment-1566631014
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for preparing this!
Review checklist:

- [x] Confirm build failures are present before this PR:
  - [x] `libsForQt5.mlt`
  - [x] `digikam`
