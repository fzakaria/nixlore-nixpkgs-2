From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doas: refactor config generation
Date: Fri, 17 Mar 2023 14:07:33 +0000
Message-ID: <221632.r1346020960@nixpkgs.nixlore.dev>
In-Reply-To: <221632@nixpkgs.nixlore.dev>
References: <221632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221632#pullrequestreview-1346020960
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM overall, but I'd like to see a small bit of clarity added to the two settings that can no longer override `root`'s rule (see suggestion below).
