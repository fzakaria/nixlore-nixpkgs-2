From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Wed, 21 Apr 2021 20:05:23 +0000
Message-ID: <120084.c824323734@nixpkgs.nixlore.dev>
In-Reply-To: <120084@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#issuecomment-824323734
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiles & launches on x86_64-darwin now.

`hunter`
![Screenshot_macOS_2021-04-21_21:53:06](https://user-images.githubusercontent.com/23431373/115612896-0e402b00-a2ec-11eb-9db6-d833ca94ab4d.png)

I think the `of length 0'` line in the bottom right that was overwritten with huge blank blocks is an error message? It basically just plays a loading animation (3 `.` in front of the text cursor's position).
