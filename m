From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dendrite: Cleanup options, add global database option
Date: Mon, 17 Oct 2022 11:55:51 +0000
Message-ID: <195376.c1280739677@nixpkgs.nixlore.dev>
In-Reply-To: <195376@nixpkgs.nixlore.dev>
References: <195376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195376#issuecomment-1280739677
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, it looks like we could drop at least a few options that are currently present in the settings set, since Dendrite's defaults are the defaults we have defined, making ours redundant.

Is this something we should do, or no?
