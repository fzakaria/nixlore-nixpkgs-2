From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix firefox wrapper
Date: Thu, 03 Dec 2020 15:03:30 +0000
Message-ID: <105796.c738054488@nixpkgs.nixlore.dev>
In-Reply-To: <105796@nixpkgs.nixlore.dev>
References: <105796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105796#issuecomment-738054488
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty `extraExtensions` should remove extensions installed by `extraExtensions`.
