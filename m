Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358376;
	b=Ti84zcuLj524sFO5kdiWcD2r8mdNVnYP8L/J1HNBmiDX33+WtW16uMgCuQWQNVHVT8cL
	 TIPlym63uZHNFJJFAzuZBSPMtuEnsTZg3nNiBImfu3t/DHWhCKCUAUzC7DxSVg9sSNoYy
	 i6pzTgGLWLsOwKw/mkNOc89JfSm++SezWzJGul2dpDZ76ZrpdBhzpsMlG025A7jF+ozBP
	 vLAUZa9ZxO78evv7pFuyfFHwx9bWViq4eFeCO+P27afKwkfnvLYwjNknjzKMSyDU0r7PS
	 2xeVckGBH4KQOil2wraz3aVxnxPS6473e8hxMd094jgwKTiH452Da7pOB+X2eSxN3EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JqNbBheKaR0OAa/BkJQp+IvABIr63nBwA9ny4+wM4Ss=;
	b=r5+HbuRItoTlhZllrj1UH4xXTYqFCz2tObllc6AeZY5/MV5kv9eUTmNEmbLqudlIEdth
	 XkHej8LddQRLPRnLicJmOwEVGr4hHRNquI0jpVdwkWF39RbMlCe/ZDypgDcIjdVg4yxCY
	 pTJ4WB3eHBQB14By2YscaDzQAnbuvA657JtPB4v2RQwer5o3cKIxnnHoCp8FIbI9rNNuq
	 T0ZcmnF2ZY49E2vRSo3QDSxiJZBLMhp8je/vR/wKRlGUJR54YkzdhZ5wVHXq9+Ksm3p4Y
	 BWBmIBAJuQ75OWYsGwaUCZwgQwJZCpWXLWQgogKbo4FXy2eKG5oqhvK0M5R5HnwdqYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+5oDbs7;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DC1606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46DC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T+5oDbs7
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a3a7cb097so1964041eec.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358374; x=1797963174; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JqNbBheKaR0OAa/BkJQp+IvABIr63nBwA9ny4+wM4Ss=;
        b=T+5oDbs7cjmkjhUOwzG/I0Cr0MVhl8EO5wvBGVi1RZMtUVt3UO8CQnazCWiaaYFdAu
         lDcN9Py2HOLl6y+1ryu5QUD7fiUrLGYUevr6f497Ka8wgPvTeGXxpgwNYwsr6m3XlJrE
         AoqNnJuJNgDAAeG/rcS8Mh4jwLyUHnhm1ZLe5S/SBBqUh7b1FOatoQVas2TnqLBNdz4Z
         EnpgQV6Ky7XqvxLN0CZY5xiPNNm2HON0KyRxoMWfpvM09sii/S0L1raZW3BijFKOk2N8
         eHBrKL05VBPQONd69+GwAy/L2Ku23f5IF3t33lr/HaDG0UfPRXYlgl3YgZ7QDs5zsTBN
         K17g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358374; x=1797963174;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JqNbBheKaR0OAa/BkJQp+IvABIr63nBwA9ny4+wM4Ss=;
        b=fbn9h3hwkxpxIIHMYe2Ap1qVHqKZTFRKGS4FzeN/EIknjHfLI4JBDKRjbfzUo7uYG+
         eUL9ZdBejDWch7Id7Qy51U/Nn+YnbxKQha7dSQlzYK6dKHtufMxOD7foAk+f48+knBti
         JqnoDNpOxqgZGeo/JaG2nbCWBwQlCBf9LFzSnCjLxAWsujzbphHll3FPQO2ywzXq7Xye
         m/9Kj6Egj+yf39qEF4sfDU20J5G3SyKcFD3YgBC4cz3GRLQifS7l78eDkSu7nwdESABJ
         3Z6mnP0AItWvLqV6xd1WWcdOhhxwcvsYExhwN8Dh6TeSLlevg52PNjcxwMy7cKzHLmDO
         X8GA==
X-Forwarded-Encrypted: i=1; AL+hErFDQmfw8StG+D4VcE0ERFHIH8STKQDn5mn6E1gRl99brnmVxTjUd/jZBbNNU2qktZjA8o0vBk9jESU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl6/SVojw48HT6h5yCNwPCxtYTGmCt/pLZ+o22dTIsCS364BSg
	he3NKmGno1y+dUnc6AGgNNoUA5bU3pd4UMoR1mo8QyRGLFFTC0+Mz9woJMUBvNvc
X-Gm-Gg: AZFdTZdigodUTjFa9Box7U7xz8/CxPQu1/MuVh05k4LgnvwSqwQgW48IQwQPffujj3j
	1YLpqWkgjdMkDs8vfFtv6iWlMR3Ni6BB3OCQ/o+kF+uNnXm4JCgx2zpREbWpLZQcz5+FTPgdrBo
	Jt6tsN2Ro3kT2CHcUCUhwQA812npiF4pRuDamP1AesUamE7xGyl5AQHCj9gTBJcR2EqzMlEscCm
	vk5lchMHkAraO1zNT/PCF/VpA/ki7kCp+a9NKAWNh0zCTCVZ4zS8EgqP3QmQi+r3Aoi5DcfjEpJ
	qAbmYA2WQXKLzF6U37z9y0ozvNm7FKXqTTSIdbEIHnqY2HuCK0iNoSuFB6s8O0VPTfh3JbG02tk
	UnSaCgS9cQ5v7sRKOUh8THWcBDlRP6KM+hIRvyyI3P5YP3n2ODpoY8kIqEoFGxng0Ls7H4qhDQ3
	zXYLL6TDTE2LyPf5fu/imyqPJffLlbVA4heXcx6sxbiodcU5MnfxX6P1ADEWUYxNzGW0Ifo0Abb
	Spa5bH2f5W2fnU65K+j6ShwIW9ktkqT9+0PpNWLxkAXxEFHkLPIu4WdDCYss0OHWAdmhthy3IWV
	Nf9HReLYztUIN/LP/b53dJfdX/bGE4Xb7tpnCEOQrvenC1qRcNdU9zYAmfjgYSp7b0usPlu+ERu
	lmQGWgIcNITgIfotOUDSaPDvjfkLr3w==
X-Received: by 2002:a05:7023:e4a:20b0:1b6:1fd3:dece with SMTP id a92af1059eb24-1b857c0654dmr248907c88.7.1797358374010;
        Tue, 15 Dec 2026 10:12:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:53 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v4 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Tue, 15 Dec 2026 10:12:42 -0800
Message-ID: <20261215181251.742256-1-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Claw's configuration driver talks to the MCU over a single control
interface with one command outstanding at a time. Suspend and resume break
that assumption in three places:
  - A resume that resets the device leaves the driver holding state the
    MCU has thrown away.
  - A reply can still be in flight when we suspend, and a store issued
    against the suspending interface waits its full timeout before it
    fails.
  - An RGB write issued while suspended is dropped after the driver has
    already stored the new value, so sysfs reports a setting the MCU never
    received.

On top of that, three other issues exist:
  - Four write paths end with SYNC_TO_ROM, which wears on the internal
    flash for changes that only need to live in the MCU's working copy.
  - The RGB family reads and writes its state with the wrong lock or no
    lock at all.
  - The RGB work item sits on the deprecated system_wq.

This series fixes the above problems in 9 patches:

Patch 1: Queue the RGB work item on system_dfl_wq
Patch 2: Protect the RGB state with frame_lock
Patch 3: Keep RGB state in driver memory
Patch 4: Track queued RGB state with a dirty flag and generation
Patch 5: Add a commit attribute for MCU settings
Patch 6: Re-init on reset during resume
Patch 7: Drain in-flight MCU traffic before suspend
Patch 8: Defer RGB updates while the MCU is suspended
Patch 9: Add sysfs entries for hid-msi

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. Every commit
here compiles and the series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths and is at v6;
it needs a small context refresh to sit on this series, which I raised on
his thread. Ana Veto raises a uevent when the MCU changes the mode by
itself [2], and stacks behind both.

This series kept returning to the same two problems across v1 through v3:

1. An RGB write that raced suspend, a reset, or a commit could be
accepted and then never reach the MCU, so sysfs reported a setting the
device never got.
2. A ROM commit could fire while an RGB update was in flight and write
half-updated state to flash.

Each earlier revision fixed one surface and left the other open. This
revision fixes both, but accepts some best-effort limitations:
  - A failed RGB write is retried a bounded number of times and then given
    up on, so a stalled MCU cannot spin forever.
  - Commit returns -EAGAIN while such a write is still pending.
  - An RGB update in flight delays and inbound commit or suspend for about
    200 ms to avoid committing while frames are being composed.
  - Fully serializing RGB state is not possible due to the lock order
    required by the LED core.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits.

---
v4:
 - The USB reset-resume quirk was merged into usb-next [3], so it is
   dropped from this series.
 - An RGB write now sets a pending flag and a generation counter when the
   value is stored, so a write that races suspend, a reset, or a commit
   is replayed instead of lost, and a commit that races a queued update
   is refused.
 - The commit attribute now lands before the suspend deferral, so the
   pending check exists from the moment the attribute does.
 - A failed RGB write is retried a bounded number of times and then given
   up on instead of spinning or being dropped.
 - All reads of the suspend flag are marked, and the ABI entries now
   match the errors the driver actually returns.
v3: https://lore.kernel.org/all/20261211030844.1379480-1-derekjohn.clark@gmail.com/
 - Disable the RGB work item when draining it in claw_remove, so an
   in-flight LED core callback cannot re-arm the timer after the drain.
 - Clamp the brightness the LED core hands to the driver, and add the
   Fixes tag the brightness change was missing.
 - Refuse RGB stores with -EAGAIN during a resync, clear the pending
   profile flag when an RGB read fails, publish the re-synced profile to
   the LED class, and keep a pending user value for rgb_enabled.
 - Sample the RGB generation before frames are composed, set the pending
   flag in the same lock section as the counter, and stop replay paths
   from forcing an extra write pass.
 - Emit the change uevent once a re-sync finishes instead of on every
   retry, and do not burn a retry when suspend closes the gate.
 - Drain cfg_resume before the suspend gate closes so an in-flight
   resume cannot reopen it.
 - Correct the ABI entries: -EINVAL instead of unsupported on reads,
   -EAGAIN on writes only, true or false values for reset and commit,
   the (not set) read sentinel, the full button mapping value list, and
   the errors and cached reads of the RGB attributes.
v2: https://lore.kernel.org/all/cover.1796595081.git.derekjohn.clark@gmail.com/
 - Rename apply to commit.
 - Keep the requested RGB state in driver memory instead of reading it
   back from the LED class.
 - Drop the brightness_set_blocking change.
 - Retry a failed resync three times and refuse mode writes while one is
   running.
 - Serialize the RGB read against writes under rom_mutex.
 - Restore rgb_enabled after a reset.
 - Close the suspend gate before the work items are cancelled.
 - Track pending RGB updates with a generation counter and refuse a
   commit while one is queued.
 - Return -EAGAIN from the commit file and the two mode attributes when
   the MCU cannot take the write.
 - Document every attribute the driver exposes and add an F: line to
   MAINTAINERS.
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/

[1] https://lore.kernel.org/all/20261211082859.97967-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261214020148.29140-1-green.koala2979@fastmail.com/
[3] https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usb.git/commit/?h=usb-next&id=ba41ab8822cfdd9a9ee1c4e5772a7c4ea5cfc4bd


Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Track queued RGB state with a dirty flag and generation
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  Docs/ABI: Add sysfs entries for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 286 ++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 638 ++++++++++++++----
 3 files changed, 800 insertions(+), 125 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi


base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.56.1

