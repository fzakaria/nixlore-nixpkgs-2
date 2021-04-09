From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: reenable tests, add necessary deps
Date: Fri, 09 Apr 2021 12:25:01 +0000
Message-ID: <118879.c816645371@nixpkgs.nixlore.dev>
In-Reply-To: <118879@nixpkgs.nixlore.dev>
References: <118879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118879#issuecomment-816645371
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann are you sure the tests are properly executed? Since I get the following output while building:

```
python3.8-mailman> writing manifest file 'src/mailman.egg-info/SOURCES.txt'
python3.8-mailman> running build_ext
python3.8-mailman> ----------------------------------------------------------------------
python3.8-mailman> Ran 0 tests in 0.000s
python3.8-mailman> OK

```
