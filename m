From: "rosegayming" <rosegayming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thelounge: private -> public
Date: Tue, 20 Jul 2021 20:05:07 +0000
Message-ID: <129559.c883659641@nixpkgs.nixlore.dev>
In-Reply-To: <129559@nixpkgs.nixlore.dev>
References: <129559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129559#issuecomment-883659641
X-GitHub-Login: rosegayming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default should be `public = false` to follow the project default.
Also, afaik thelounge is mostly used as a personal client, and the default config should reflect that.
