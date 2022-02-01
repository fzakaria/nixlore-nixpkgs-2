From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/15]_=F0=9F=8F=A1_home-assistant:_spring_cleaning?=
Date: Tue, 01 Feb 2022 15:40:06 +0000
Message-ID: <157213.c1026982496@nixpkgs.nixlore.dev>
In-Reply-To: <157213@nixpkgs.nixlore.dev>
References: <157213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157213#issuecomment-1026982496
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going back to draft status, since I want to revisit the approach to packaging custom components and lovelace modules. Especially considering what we can take from https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1004355349, like a custom `buildHomeAssistantCustomComponent` function that understands manifest files, etc.
