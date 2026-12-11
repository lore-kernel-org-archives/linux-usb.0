Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958527;
	b=aO71SkL4Kn8Joqog6dh3Re9oSk7RBenJu7ME12gu60l+DS/m9Hcdx7ma3xoM6Zs9VF+P
	 CzicmYGBOcHeko6FjbXzlWBKZBx80soM0j9md9hEbqYGiA8pqyjWoqGBoIWM5xJYNMue8
	 2wXI0z111YY0OX8ps81DRsltr7j7DqqBShK1ksrv2s+W7GJ7r0rK3F6RJ3OpmJWII30XS
	 5luEz238/MUUKkXFQsybTdjIU2YEczxc3nKre9u1zeqJdCUOl1OIh2nzxDBo0/WvofQhT
	 9SOCKeC3WfAXY9KaiinyEVOSFDr400zL/3O1L3XlfhUzDDdR/k3plRbctvc/mH3n4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
	b=2eXO/ZLTOk0zUva2eKmSajS5gC9/a3SVgpdkSLuOzus+FgqMpSCVSK/kA/4TdUPqi2Ce
	 uLAYlCspUicJbZ6rhWagfNYCIWw8uUFtlNTvAdQXppwCHbOf8zy96pHD/QWl/6/ZKvq5F
	 2iVaMvTkIioo+36XlA4l/Uh6cah+SJ1d7FuGQZPLkcZDW8M4Jcoq9ERC5YE6Uf8nYG2hv
	 Q9c670jas3BkreNkK4aGI41VitTG6iWE8QV+6EnKosb8Mw3WOIVXM4tR5/ljmWAUpNiZk
	 P/jkmaJoSrxK+lLyUgv2rVuZQEkhF5aaGnpUoiFVoRVFsmj8dFVmnW2TBFLIKD0RAfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrqO7GeU;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A72606A31A
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81A72606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zrqO7GeU
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3874cf36e63so649509eec.0
        for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 19:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796958527; x=1797563327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
        b=zrqO7GeUOv2U3yFb9fpCrSUNcQ3LDLVFRegL33mEB0w0Vvs0qw5SMN6FiF+sFgzElz
         BNtEAbBoMmgId55ZtBH3lTQ0yfaVW5SfdJgfdiD8D5q6OV5rAiekddZKUzaBGc3MMgSX
         K4l+69KUMIlSICQGRosBV0m0QqeOjZvSVaFQUakanc5zFQrzeC12B6WvXlyF1BIQ3/Fv
         QpZLPYb4j+2LoCuiYIUBI8RmpUDIEz9yxIApMazsw5uWrD6mHUi6nhRzQguMMX43XFVN
         jEJgre9TXOHZBeNby8tDsvBZtUdfW7lPtlAeHg+wnv9frgGBgCbHp0b3qByeXhhjzt35
         P2KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958527; x=1797563327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WL+wqblx3knuoWIANdpy6Guva2LaLXce39jbsYc4DH0=;
        b=Aei8KPfP2GISq1voD99xrnolDzkCHK3jLdKYuUQG2ObRlpdQo7QzWhCJ+vbtvWDX3B
         ASqjxhquDQFak0x+Si893oZDyMk0waxGfzjCxY5Ra4Ii8p2fvQgJy7o+/SpU3ZQdJs7j
         hRiIdIoPqjw35aFCXkUkZyqEK3CUMMxLwJsquz3PBm3a6VNXJoyhPmQotjNBXGhhl9SR
         NAMqYz1uQC86FDaxeJjjVli0fINGOw/Y1dOhIPyyrM+whBXK/IawdgHIr4ix1jgIMAHl
         ruJ2s0+Q4JztQQ0Vw5PhYuPsgBotjIT+Sfwafh++bFbrL4kxpOBsIowTZTuFYWMlwNBD
         +fVw==
X-Forwarded-Encrypted: i=1; AL+hErHPoTqgXAmnGyuzev46sI+7zOWkPcGmO4/SNg0LO6CqrA8yhCKY4LapPkUSiW9Maayc6L50m4W3pns=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVlcCIFMv+8+RT87Vrzw1DwOlP+gQfbP1nUhh3X7NPN4Q+Dm0G
	+KH8zxgOHCAKWx0Lq+BtW6k7qDJWSdFIn8CRd09w0Iy+X31evYvlExA6
X-Gm-Gg: AZFdTZdJO0WQNgGBHdbF7eIKWcDw6udpbz++XaFF2Ug/dQkfAflJNqiEE5vuoZ1eH6P
	cJV0f22njJnstI/yFsU65us2QaMaA9Qpu1ckkoPIU9+Axj9MPuZ+5+BKDT/JgZD7SliIWskDfj2
	WeEPcLfPlT6a0ZJp7Ujfm0XeEm9kFYspLqVxZ4dham+CLOF8gsDbiY9waZtTmexEUuRhonckLLy
	ls6ExIYFHzpEebt/bcNUlfMZcmupowenVZ8dc0Otkw4qms9WnmPPG5XVMIXfVcl5oJZEMSB5wN+
	os3ODFN4xT2DMm4xPCG1o5c8mziBOnjDEHiqTkpXo6en5faspHOQIJy0G6WE7gs+6w8UEBmkjpt
	kd/qz3OngMjaxNRc75Cnvs5CnFMOmIwldZJfA6VBBL67+eGKQLxKfENDT8FSfWwujjtBhcquxGg
	NaccFALpFygCZEzOxGQ2Cm2VSdQt/SZmSWESPdfmljtw6YnVflbl0qNinJsiiamJMbOJMJpDZZC
	UQfhRxg4WEBER+LE3opry5oxkWrBhrT9uanwldFTnku+rUYfBFgLAKGY68/b6p5cHP6rfchuAa4
	jcVg4T1cDnKiukwcOjV5qn2xLhGFhgrZA465BCuL9LqCJHsSRX9I3dF5BQNaLdO07C/UFROW6Rf
	x0MN9tEE1SQ8N1Sy11gxmsmNfLc6sgA==
X-Received: by 2002:a05:7300:8185:b0:36e:800a:71fe with SMTP id 5a478bee46e88-389e34c1a51mr1353358eec.1.1796958526360;
        Thu, 10 Dec 2026 19:08:46 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797929sm920007eec.19.2026.12.10.19.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 19:08:45 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Thu, 10 Dec 2026 19:08:35 -0800
Message-ID: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
Patch 2: Add a commit attribute for MCU settings
Patch 3: Protect the RGB state with frame_lock
Patch 4: Keep RGB state in driver memory
Patch 5: Re-init on reset during resume
Patch 6: Drain in-flight MCU traffic before suspend
Patch 7: Defer RGB updates while the MCU is suspended
Patch 8: Add RESET_RESUME quirk for MSI Claw
Patch 9: Add ABI documentation for hid-msi

Greg, patch 8 is included in the series so it stays testable as a whole.
If you prefer, I can send it to you on its own through the usb tree, just
let me know.

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. The USB
quirk was found by running usbcore.quirks=0db0:1902:b on the MSI Claw A8
before the entry went into the table. Every commit here compiles and the
series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths. I asked him
to rebase it onto this series and sent a sample diff on his thread.

Ana Veto raises a uevent when the MCU changes the mode by itself [2]. That
patch is independent of this series.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits.

[1] https://lore.kernel.org/all/20261205062637.84074-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261117132448.57489-1-green.koala2979@fastmail.com/

---
v3:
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
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/


Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
  Docs/ABI: Add sysfs entries for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 270 ++++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 508 ++++++++++++++----
 drivers/usb/core/quirks.c                     |   6 +
 4 files changed, 667 insertions(+), 118 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi

-- 
2.56.1

