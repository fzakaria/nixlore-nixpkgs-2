From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make socket activated user dbus session mandatory
Date: Sat, 12 Sep 2020 16:40:09 +0000
Message-ID: <97801.r487240937@nixpkgs.nixlore.dev>
In-Reply-To: <97801@nixpkgs.nixlore.dev>
References: <97801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97801#pullrequestreview-487240937
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. Maybe change the wording to make clear dbus is socket-activated *if it is enabled at all*, so no one thinks you made dbus uncondititonal?

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
