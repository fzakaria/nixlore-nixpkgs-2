From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mruby: 3.1.0 -> 3.2.0
Date: Sun, 26 Feb 2023 13:52:01 +0000
Message-ID: <218207.c1445367190@nixpkgs.nixlore.dev>
In-Reply-To: <218207@nixpkgs.nixlore.dev>
References: <218207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218207#issuecomment-1445367190
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lot of these CVEs are covered by  #160679, #168676, #160679 et al - `mruby` have a habit of putting out CVEs for issues that are only ever present for a short time in development versions (perhaps they are put out by a third party that doesn't understand).
