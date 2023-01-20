From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.8-staging-2022-12-01_=E2=86=92?= =?utf-8?q?_2.1.8-staging-2023-01-10?=
Date: Fri, 20 Jan 2023 09:14:57 +0000
Message-ID: <207424.c1398112935@nixpkgs.nixlore.dev>
In-Reply-To: <207424@nixpkgs.nixlore.dev>
References: <207424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207424#issuecomment-1398112935
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's about date in the title? why this date is kind'a old in comparison to the file contents?

Because multiple updates to the `2.1.8-staging` branch happened to the OpenZFS repository between opening and review and merge. It was originally opened at 2022-12-14 and approved relatively quickly, but took so long to merge that I force pushed updates multiple times since it had yet to be merged rather than opening more merge request and closing this one. It's easy to forget to remember to change the merge request title on proprietary Microsoft GitHub when the Git commit messaged title had already  been amended to reflect the new unstable date.
