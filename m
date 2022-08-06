From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Flutter: 2.10.1->3.0.4
Date: Sat, 06 Aug 2022 13:55:31 +0000
Message-ID: <173200.c1207219174@nixpkgs.nixlore.dev>
In-Reply-To: <173200@nixpkgs.nixlore.dev>
References: <173200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173200#issuecomment-1207219174
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any news on getting this merged?
Doesn't make sense to me that issues with `fluffychat`'s build should prevent `flutter` being upgraded; if [upstream](https://gitlab.com/famedly/fluffychat/-/blob/main/pubspec.yaml#L7) doesn't support Flutter 3 then it shouldn't prevent Flutter itself from being updated to 3 in nixpkgs.
