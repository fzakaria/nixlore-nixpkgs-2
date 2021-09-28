From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-manual: init at 5.14.14
Date: Tue, 28 Sep 2021 07:10:54 +0000
Message-ID: <139672.r765047489@nixpkgs.nixlore.dev>
In-Reply-To: <139672@nixpkgs.nixlore.dev>
References: <139672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139672#pullrequestreview-765047489
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, 2 nitpicks.
I wonder if this should be an output of the kernel package itself (e.g. doc), so the correct version is available for every kernel that can be used.

Reviewed-by: kloenk <kloenk@users.noreply.github.com>
