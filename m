From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack crashes at start
Date: Tue, 22 Feb 2022 18:04:55 +0000
Message-ID: <161402.c1048069805@nixpkgs.nixlore.dev>
In-Reply-To: <161402@nixpkgs.nixlore.dev>
References: <161402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161402#issuecomment-1048069805
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

There is an issue in old Electron versions when running under Wayland.

See:
- https://github.com/NixOS/nixpkgs/pull/154003

cc @primeos @Synthetica9
