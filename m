From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] wordpress: 5.3.4 -> 5.5.1
Date: Tue, 06 Oct 2020 20:31:39 +0000
Message-ID: <99896.c704535988@nixpkgs.nixlore.dev>
In-Reply-To: <99896@nixpkgs.nixlore.dev>
References: <99896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99896#issuecomment-704535988
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this actually necessary? Upstream doesn't seem to consider this a security issue but nevertheless backported the changes to mitigate it to 5.3.4 - https://make.wordpress.org/core/2020/06/09/wordpress-5-4-2-prevent-unmoderated-comments-from-search-engine-indexation/
