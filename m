Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792837;
	b=boA3lze5iVBft6eTgK/VIU2HTqCxokAF3w1BxTUT/KM5GxB7yD3Ol48eR4DiMQc8lxDF
	 CghsT9Njh6P1Mp95rRWsBGckK4s+M+QtqbNlkIIgMRM15XFloOs2WCzzdem8DiL5694EV
	 3/9RBpDmJ+3kCAVrFypJ5ZmsVWZCDZkgOLrsTT4iolZ47mKqnKHE9ZzzmW5gQGlwDxFW7
	 rjm7eGI11yNGVLQjsrHIW6DdPXL6s7cvvJUjt9l5R1945vkfvp/vDiseEJ0WTUX3COgSg
	 leNKzH3L2RUpVsaXNyrL/SneqgjwN89756tKEbPoqNf1xPKc4tXoa/wM1mDaCujWCyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
	b=oCDaFFVceXawj6rHAmDh2ySK/2PMrvr0jCWP20fESxfoGFTwUT2WfjBvRrgdwvuygwu/
	 hOhxtKiHo/HOpz3bupcyx31cyWeOpr1MJ8R300e3jzfL7Dxkaqp1HzooUgd5SfqS5BahT
	 Sv56DLYk0ayYdJysz0Cy0J8KO9bLtaXHsMmtYlK2wCJd0tvfDrpdeTb29MRlNQ03DvIwe
	 CPFDxUPkWdo1usy7B32yJBcCqkBfFasAn0ELHzqM99sKuZnyUNlRhsSoQh1KRMa56ySa4
	 Ja6hNYwh26LtN60juknt1ronWZHC89UthGC2y0m88JiFDx4SRMY/RnCSlfHBpOdMSLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q8jcQoZ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D6E606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97D6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0q8jcQoZ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso14824025eec.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792836; x=1799397636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
        b=0q8jcQoZrknaFFIe1Tgww4lYJXG2o5NIVxxQKQlJ6MwJ20wRsvYCLFpjH3b1Q17Xme
         zG/l/NbFRYh0bOAqIHv/JoxujWVcSvu9dMOWNABUYzIu0WLZQ2BYoz9kZs11q+BbNXzL
         2wCe7geAM6Mqp/FKGg4zMF7XOmJJ5OXcJhuuapFkrcF+GNY/U++NbSr8b48jUuGZRYbZ
         1apTBRLe7Z+4KhRAf+BPGQd00YOHEe7gfEdyI09CGKi0zINpGU4+BIt/XI2889O3twZe
         JiIcYQmbmC7oJIZC6rGmPrlro7VVfNlQhpq1VJxDW+zl+fGpYTrO6Luorwkbf4LI82M3
         XxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792836; x=1799397636;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHpTs3adQONUuZJWBEdRf0WQKObF0h9M7nx7UmCsRj8=;
        b=x46nuHgpGmoxLA7gpwcNswV6BiC7ZaLz3HEltz7OPW3HQTo/S8lSA1+FCRwRTQTXdf
         VGw/YNbu3+Uz2jVm8XxqC3xJ5MOBWMtukcH6jS7Lf1uZ3r5LZ434+95jX6649tiZ/Oxg
         e6zG75GasNB1a1z1LtFD/IsrFsmak/0bpimv6EM+W0l7rup7Fmceex+m896sv8RyfIav
         aWOn/6mVco1awDBMJ88fi5sI/Y+hvNzXL0uiSDNyv2hkm7ZMUYWoDJPHPWvrVM70chOp
         G6qEoVXZd8WFvX97xxqW9pfrHJak7zQbEhu39uTXL2jflS5XOl7yhd9uog8x3mJeO514
         chVQ==
X-Forwarded-Encrypted: i=1; AL+hErHKu5CNgM1x84Ff82E3rX2fSz1uoZwTvjxaweOZjW6RSavgN6vh5AToLHMUVT5Oc8xnyDLZPu4x7bs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH36KhqMED9fTuXurskKXSNxZoB9p3pudqD814N6Zo/EyaLSm43
	PsoSSim3irlOCq8wvFxTM0QtHDdcPtGlF1eeR2G5eDoILotLQ77ppj+j
X-Gm-Gg: AZFdTZeT6996pUJj1awrHRuMsYliy92MXQGygaAAgYWwmLS707mhk3+VLKpYZhxslPZ
	a74seU9MRSAm6wes0eQRQ4jfG6Z2UF1SRfSP0gckdtfZWIpNLkDQDQVL/oTzME6vVo5dPt29j4s
	cLuwgDXtNEaa71+DqsZ8ux04h/8i8qvC5YPMwmqMOuKzkUC/ypDj6qFPfMAC7APclbp6OAW2D1I
	CjGnlsOlB7zd0ewYeBKFx09EDn2yhASZa5+ULCmhUzuvVwZMeWJxd/MadLs3KKDdrMxBWAoUv/b
	4tnHj5989cTeHS/tgB9x31tHgvKhU9ZnzE+nKUxi56EDpt9U7oKkq5mc5az7CJPROtv9J/5nUph
	CsjepXtKo51PLQetZT9LEuBClPfWcVdFOhl0KnPHAoMTwiBiaBG9qlwo53Glt14TxClQjCpl+2F
	XEC8sSl9Bhe+YFO2HRvXeblLglHmHfb8oqPwLozjDhM/n/v3zcwBq+hrCYkiSf5nmdaelUSA49P
	v1Gm9e9RlKm9L9Gs+ohI+IAspqDMxQgiFuw8H/NxX3Gl/PcuTFh8drLYWINIx5Ec17ewY9lKwCH
	/sc6QrMTHC/agntSgLHaE629dLYMmnX6jjKOI12U0LGX++lsYkCYmUoJfyyhEOwvgRcIo4/e1NZ
	T6UEiiDQS+bdMorZw/NcHMsCdLbHnFobcAt5OQe4wgn85RaGZcslKR91G/j9ycVqykGB7dIjHri
	M=
X-Received: by 2002:a05:7300:dc11:b0:38a:3cd6:10f7 with SMTP id 5a478bee46e88-38b181e6befmr41300004eec.4.1798792835571;
        Fri, 01 Jan 2027 00:40:35 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:35 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca
Subject: [PATCH v4 0/8] HID: hid-lenovo-go-s: Setup, RGB and suspend fixes
Date: Fri,  1 Jan 2027 00:40:24 -0800
Message-ID: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

The driver configures the gamepad by querying the MCU after probe and
then registers the configuration attributes and the multicolor LED.
Several paths around that setup and around power management leave the
device half configured or still reachable after teardown, runtime
suspend closes the interface under config traffic, and the LED
brightness callback can be reached from a context that must not
sleep. This series closes those gaps and corrects the reply handling
that costs a needless timeout. All eight patches are fixes, each with
a Fixes tag and a Cc stable line.

- Patch 1: Stop and close the device when the configuration probe
  fails.
- Patch 2: Mark a reply as stray only when the wait expired or was
  interrupted.
- Patch 3: Cancel the setup work on suspend rather than disable it,
  so it can be queued again.
- Patch 4: Queue the setup work again on a resume that leaves the
  interface unreset.
- Patch 5: Register the RGB LED callback as a blocking brightness op
  and drain writes before the transport is stopped.
- Patch 6: Let config traffic wake the interface, queue setup from
  any resume that finds registration incomplete, and drain the setup
  worker under a suspend flag.
- Patch 7: Retry the MCU queries when setup fails, with a delay that
  grows on each attempt.
- Patch 8: Fix the OS mode restore after a device reset, so only a
  mode a store or a GET reply provided is written back.

There are some known behaviors flagged by my local Sashiko runs that I
attempted to fix, but the solutions introduced more issues that were
worse than the initial problem the solve:

- raw_event() caches the OS mode without taking os_mode_mutex because
  it runs in atomic context where sleeping is not allowed. The
  accessors use READ_ONCE and WRITE_ONCE so no torn value is possible,
  and any staleness lasts at most until the OS mode query at the end
  of the next setup pass reconciles it against the device.

- The mode restore writes the cached mode without reading it back, as
  a check would add bus traffic and a failure mode where the MCU never
  answers the GET. Setup query runs immediately after, so a failed
  restore will reflect in the sysfs.

- Setup registers the attributes only after the MCU answers every
  query, including the OS mode GET. That is intentional as registering
  would spawn attributes that do not reflect the device state.

--
v4:
 - Take rgb_cfg_lock in the profile store so a store cannot race the
   queued brightness work.
 - Drop the cached brightness update, a queued write that went stale
   would restore the wrong level after resume.
 - Flush the queued brightness work after unregistering the class
   device, so a store queued past the core's own flush cannot write on
   a closed transport.
 - Skip the retry re-queue while suspended and let a system resume
   re-arm the retries, so racing into the suspend window neither burns
   retries nor logs a false give-up.
 - Leave retries spent after a give-up while the device is awake, only
   a device reset starts them over.
 - Move the retry decision and the give-up log under cfg_mutex because
   v3 touched the count with no lock at all.
 - Charge retries only to the session that started the pass, so a reset
   arriving mid-flight cannot steal an attempt from the new session.
 - Serialize OS mode stores and the restore against each other with
   os_mode_mutex, reads use READ_ONCE because raw_event answers from
   atomic context.
 - Block config traffic while a system suspend drains the setup work,
   so a wake dispatched mid-drain cannot reopen the gate.
 - Queue setup from any resume that finds registration incomplete,
   covering a device already runtime suspended at system suspend.
 - Take rgb_cfg_lock in the RGB show handlers so a show GET reply
   cannot land while a store composes its tuple.
 - Re-queue with mod_delayed_work so a resume re-clocks setup when a
   retry already holds it pending.
 - Add patch 6. Let config traffic wake the interface.
 - Add patch 8. Fix the OS mode restore after a device reset.
v3: https://lore.kernel.org/linux-input/20261216185036.4054918-1-derekjohn.clark@gmail.com/
 - Initialize the default brightness and clear LED_UNREGISTERING before
   registration so a re-registered LED does not stay dark.
 - Add the Fixes line for the move of attribute init after the device
   query.
 - Compose and write the RGB profile under a driver-owned rgb_cfg_lock
   instead of led_access.
 - Skip led_access in the callback because the LED core flushes the
   blocking work while holding it.
 - Suspend and drain the queued brightness work through the core with
   LED_CORE_SUSPENDRESUME. The LED now goes off at suspend and comes back
   at resume, the core's own semantics.
 - Check the suspended gate under cfg_mutex so an in-flight write drains
   before suspend returns.
v2: https://lore.kernel.org/all/20261215233634.1433248-1-derekjohn.clark@gmail.com/
 - Clear the driver data pointer when the configuration probe fails.
 - Report the interface as ready only when the probe succeeded.
 - Unregister the LED class device when devm_device_add_group() fails.
 - Check the configuration state once before queueing setup on resume.
 - Drop the schedule_delayed_work() check when queueing setup.
 - Gate every MCU write while suspended, not only brightness writes.
 - Drain queued LED work before the transport is stopped.
 - Unregister the LED class device before the transport is closed.
 - Guard the unregister and the suspend drain on the registered flag.
 - Hold led_access while an RGB profile is composed and written.
 - Clamp brightness above the maximum and publish the applied value.
 - Clear the suspended flag once on a resume that resets the device.
 - Clear the setup attempt count on resume.
v1: https://lore.kernel.org/all/20261211005908.1162868-1-derekjohn.clark@gmail.com/

Derek J. Clark (8):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Let config traffic wake the interface
  HID: hid-lenovo-go-s: Retry the device query when setup fails
  HID: hid-lenovo-go-s: Fix the OS mode restore after a device reset

 drivers/hid/hid-lenovo-go-s.c | 404 ++++++++++++++++++++++++----------
 1 file changed, 292 insertions(+), 112 deletions(-)

base-commit: 52a657c482cab1c8054ed1ed5acdfe5f7200bda3
--
2.56.1
