From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calls: 0.1.5 -> 0.2.0 with init of callaudiod and feedbackd
Date: Thu, 21 Jan 2021 17:56:40 +0000
Message-ID: <107681.c764829769@nixpkgs.nixlore.dev>
In-Reply-To: <107681@nixpkgs.nixlore.dev>
References: <107681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107681#issuecomment-764829769
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated calls to 0.2.0 and fixed name and version for feedbackd to match the naming rules. Callaudiod cannot be updated, because calls depends on 0.0.4 this should change in the next calls version.
edit: Also fixed the merge conflict and removed the label
