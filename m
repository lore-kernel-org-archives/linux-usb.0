Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571736;
	b=LdpdZTeLUf2SiD2+JrySYEQy6Sy9PXgzADpE3/XMIEBGDWQDhfDVUDqzGYThOXoVTUmN
	 8sI/sFH2ds4yn4GN+TPn8x8tx1199uP9gmq1SVqZkZC+P20wfO7t/uxvUpRtBieda/uEe
	 Sc0qzVV4KMpmw8oD0pzUJolrg1x2W6wZqkIHjQ8RcXrF03iZPJ8HMpU8ekHAmEm7psdh9
	 O3Ardvsdrk0QJCf+LSYXRv+NvrBH5/9WnHT7U5oFNpLILitXhuAgtNkvi4d+38thBzmuo
	 vdLmLdesSrtWpO/m2xbhT7TvXUSYT5AbUeO//369q4RBxlFSBE3Xq29Gss8aoQQYX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
	b=BEoiEh1IaKzuN8ZqfucDo2IkK84XsZhApgEiO04vfkLCHB3GUuDdDQ/oLVfiICFDyM2F
	 wMo3YbSFXMJ/miozgQXxwCHsB9GVNK3FYkBB35+21tUmVbcWL37HrovP6yxfuBIwjWGum
	 Fv8RvUrm4+SlDwl6xQ9pg46satQ/yXUuyVL9cD7NOr5MsP7y8OwI+wibIt9lIn+/x+si8
	 jhszrkISYojYNMaTQA6xz/IHZQxrzY9CpsBBCz4GdWWc20lNFmHmR+CEFjUuAGOxcnahc
	 1lOof2m5+q/ctv9rfP0aFkRQqjZTR4o5vQ3lKWBu429tQeC9Bahq4Q1F6/WokGq2RJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkWLEzS;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEA6606A32C
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 05:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEA6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PxkWLEzS
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b589050416so2167571c88.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 21:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797571734; x=1798176534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
        b=PxkWLEzSzgsPMa8rEgVvkCPg+FOnr4LmoAsDXBoaC6acqEiEsOjs4APjw8UxJ7uWVA
         0kQFV6pwfSojg/cn1TFF/WB0SjlaXvw0L2G6uaZyoysjfBko/1kp2s+tEsFLJCLB5bTP
         OVD2u51wRB0MxeXijBMrhJFoXNjG5APOOAY4xExIR/g+tKMLfuVo8NTAP/iIXNKetv2a
         jCRpOa0nH0XfbxogLjF8XToCThiKACjFkJRqSq4f/y3lpJmJ+kB0ULh2GCMvCoxZSeU4
         JZLlycP1ELDwmh+pa/Q1UPgZumyivvWonuqft/SE1AujtwVw0ohu2mEIsi1h/yThgKvI
         d7TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797571734; x=1798176534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oivW0nHD1n/wkm7SqW7WBrVx9YI3Hzdo2SVs7dnCxms=;
        b=G/XnshCQNJrKwRk4ROY94/KDslHiRd+4TSjPQfdRUAZxNrwPYLKp+dA8LoKG22iQJV
         Yy0PcxEEbLyy3oWH9PlYcMxGbgq1tKs6Y1lPyLWWahRv9hiEcJuhWWaHE852UpMHwmRc
         Fo1ytNUGr2E/HMJy0lDR0nWYuemcX0gSRcrukBxUTzFxBo3jhWpBK3bxkDDzi0ruQnH3
         66MxTPSEtWdxQKz6gJaSKQSOHQAmJSvRWebECKcf3H1SUa0treJQF6iiKvR5qH0jM6lE
         CuBdZCqdRW/K3iKvjpnrlx/dU4iOvCvzl1rlZwTdvWidb3UKKxOQHMlbC7+FMMvKHqzg
         vSQA==
X-Forwarded-Encrypted: i=1; AL+hErHuiW8ggvzSDJqEJv11am0JE+aeB6V0bg5f+86ZQGcwVkr8f9S4iGSFzxfQdEoXOPaayrqpVr3eeSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3b/W6CTpvKV85BtEatrDe/4F5EVNTLRCFJwQGtIxPXg5QV0CJ
	DGMj+IMwsD467SyTWiwNKKIzkt2qPC2T09myI3G6f+NjwYEHRy3yoROK
X-Gm-Gg: AZFdTZcbS13xAAUqkRDB8oooFK4sQa+Sr7PX1tqvNbi7bR7bwXTQu9a686wCO2utcWD
	qCfjse5f9N1k73GGWJ0M741za9TgLfoujElkob+GZJNFwJYM0w5HwXRF+RIqB6i4Mf/LFPmiPZp
	vDBTDOn0JKFv4mq3o/tNhu1Ea1dOl6+jergF1BQnNF+QXhEz5W5VdE8o//p2SPrSxxQVIIDt4z2
	zkI9D5hjZermPMNFKJjOdKKkw3+TLLxZoF1tWjMWjtYfUA6Omlq7t1v+/kz9V5uOl/2do2sSENp
	2tAKFiZZ/y4VHRKnq2TAhRFB/xy3LnlNDIcAJCU8QfqPRNCaItf0cD3bGIYahlnULVazFHx8kg6
	gxn33Tzn3Yp5G9K19zxd/udy7yDQ22TZh9JA9SJhr1etUuFwOyDS7y0Kv4/d7No7/ZxKkRbGpat
	mkbe6Wj38Eg0pYPNJlhxGo12o4gHsNwOwC72C8TCvke6cKguDoCwW8hv7TBGYKDfjUoCIswaASW
	RhvkYRCWjuZLBSaJeYOf0l1DGRtimjswcdWJ7ddrGL8W4kEfQtcWg8Yd4iGViItCR4cFy0tZBbn
	rEIpOrmJ8YfzYLzqUoSadbMFKgsdSypmwzZPRdcWlsCZJ1UQmBaxRTbJj/OGaq204vG85mzVW9S
	IXXyReVamd/HWwiCyToS5v2/eSmLpwETpjq6/wxnETHxyw/haKCk=
X-Received: by 2002:a05:701b:4a:20b0:1b6:1b5a:777b with SMTP id a92af1059eb24-1bc058c96e9mr4544087c88.3.1797571734173;
        Thu, 17 Dec 2026 21:28:54 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm22618881c88.3.2026.12.17.21.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:28:53 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v5 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Thu, 17 Dec 2026 21:28:41 -0800
Message-ID: <cover.1797555152.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181251.742256-1-derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com>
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
v5:
 - Hold resync flag under mode_lock and frame_lock, re-checked every store.
 - Return -EAGAIN during resync commit so flash never sees stale profile.
 - Stop a resync from overwriting an RGB value the user queued.
 - Hold a pending update off an MCU that is resetting.
 - Reload the stored flash profile on reset, not factory defaults.
 - Restore the effect and enabled defaults only when no update is pending.
 - Clear the resync flag only after the LED class is published.
 - Serialize a failed RGB read against the reply under cmd_lock.
 - Bound the reset re-read at three attempts and give up with a warning.
 - Fresh retry budget on a new store and on resume, no burn on suspend.
 - Lock the RGB retry counter so a fresh store rules out a false give-up.
 - Clear the dirty flag on give-up so commit stops failing for good.
 - Re-check the pending flag after the flash copy and refuse a racy commit.
 - Re-arm the RGB worker with queue so a commit flush is not stolen.
 - Ignore a brightness store while the LED class is unregistering.
 - Re-arm setup and send a uevent when the commit attribute lands late.
 - Drop an orphan label reported by the kernel test robot at W=1.
 - Correct ABI entries: unsupported on unnamed reads, -EAGAIN on resync.
v4: https://lore.kernel.org/all/20261215181251.742256-1-derekjohn.clark@gmail.com/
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
  HID: hid-msi: Track queued RGB state with a dirty flag and sequence
    counter
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  Docs/ABI: Add sysfs entries for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 293 ++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 631 ++++++++++++++----
 3 files changed, 798 insertions(+), 127 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

-- 
2.56.1

