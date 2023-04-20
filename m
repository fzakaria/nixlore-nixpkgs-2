From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscan2pdf: disable failing test
Date: Thu, 20 Apr 2023 11:35:38 +0000
Message-ID: <227241.r1393792477@nixpkgs.nixlore.dev>
In-Reply-To: <227241@nixpkgs.nixlore.dev>
References: <227241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227241#pullrequestreview-1393792477
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fine by me to disable the test if the rest of the application is still functional.

Nevertheless, this looks like a regression in either gscan2pdf or imagemagick. Could you report the issue upstream?

Reviewed-by: pacien <pacien@users.noreply.github.com>
