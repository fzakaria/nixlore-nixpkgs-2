From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers-list: add a GDPR note, avoid unnecessary data collection
Date: Fri, 17 Jul 2020 13:55:21 +0000
Message-ID: <93343.c660120421@nixpkgs.nixlore.dev>
In-Reply-To: <93343@nixpkgs.nixlore.dev>
References: <93343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93343#issuecomment-660120421
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consent can be withdrawn (right to be forgotten and all that). Ideally maintainers-list.nix would be stored outside of the nixpkgs repo so we don't have to worry about that. But in the meantime it's better to only have essential information in that file.
