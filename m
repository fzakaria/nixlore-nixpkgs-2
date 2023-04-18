From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: use electron-24 which is not EOL
Date: Tue, 18 Apr 2023 16:31:34 +0000
Message-ID: <226591.c1513471304@nixpkgs.nixlore.dev>
In-Reply-To: <226591@nixpkgs.nixlore.dev>
References: <226591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226591#issuecomment-1513471304
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Me, too. I wasn't able to easily figure out what version of electron is used upstream, though.

In Obsidian v1.1.16 on macOS `process.versions.electron` in dev tools reports `18.3.5`. It's also EOL.
