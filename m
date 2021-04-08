From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.3.4 -> 2021.4.0
Date: Thu, 08 Apr 2021 00:06:04 +0000
Message-ID: <118758.c815349101@nixpkgs.nixlore.dev>
In-Reply-To: <118758@nixpkgs.nixlore.dev>
References: <118758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118758#issuecomment-815349101
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
FAILED tests/util/test_package.py::test_check_package_version_does_not_match
FAILED tests/components/litterrobot/test_sensor.py::test_waste_drawer_sensor[pyloop]
FAILED tests/components/litterrobot/test_sensor.py::test_sleep_time_sensor_with_none_state[pyloop]
FAILED tests/components/screenlogic/test_config_flow.py::test_form_cannot_connect[pyloop]
ERROR tests/components/litterrobot/test_vacuum.py::test_vacuum_with_error[pyloop]
= 4 failed, 7763 passed, 5 skipped, 3371 warnings, 1 error in 495.78s (0:08:15) =
```
