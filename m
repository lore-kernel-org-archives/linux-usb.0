Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447041;
	b=pck5IWgpRdB/nHIia3p0R8+KqWodBjqG21ZRjdgQD627KHYJuRTECe0u4uM45areYJHy
	 lWhCB2HRcUHP3syYO6TZFRk+HDwc/gokSj/dqYJZIlleMFuL+/FRefCMuAT+fHp193Kmy
	 qATYJ1+qOQeHYdoun1/p/n9yoT1GWC293b62b8lFNRhYq1NMCjiSHeIdA09yP6LJNmlX2
	 AevWWRiZJ3IU9kAgrLskdktOJpmHIFzgYSqYqHYa7ZgtLpYc9ShcghkWXKY5xqhp/0hDJ
	 Qa0CBkIe7yECzofcDoJSOQKbFl+ddZ7HdlLdwrMnzPEtzrL9LbC1GAo63iKZgMSFuVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gIrmrL7ehyKem0LaxOxwnM+rKOAO7aFpssxLKYUtJ6A=;
	b=YPsgnwiYIJtKEBA4vWtjomcAp6+ywu/JKFXsbVosrNhz2h7L+JxEdnnr0FaeDO9E7GrL
	 8UFSNZ88ILl+xDYRXuoqhVN2X2qb7OYgV8+WqYtoA23OxWP2Qqm4+5UxFamqJw/kEepFp
	 FQxWZ9ji6LgPkzlcIDCicV1P2Eo+ph6EkV6oZUD3ftSoDrO7M1pe6Pp+CUnzVB778h6u+
	 fA7zVbixaS3kd1HAhfzm/JbCKiUU/OyVTjd8uX6lX4xlXdE35yZuLTD8G+z2O9MXC+Ala
	 ph4c2/fR6t8/KHZ6mW6oX8ABYYO3t0a1d+7O1uJYondna76tuL6vwH/zfTPUdfFr4zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNQhIuYn;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09A1606A320
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09A1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNQhIuYn
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b546061d58so5438310c88.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447040; x=1798051840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIrmrL7ehyKem0LaxOxwnM+rKOAO7aFpssxLKYUtJ6A=;
        b=GNQhIuYnQ67XiiINfM5MB2vtCAPBmb8CP2i7y5tnU89cF+rfD3TaRZ9NjBbs3WVQ4Y
         6EEeJ2Cf6nitolfL9zBCItEffod5eKgJ5NZnHIt37uqPFgJV4dD3QSqJrNjGYcezFmFA
         68E3JVC1FnCQ3M2XzC4OpV/9mojTIs0uUuzLEYFam5aUEXrjjykD+TrF5ypbQwmjrWg3
         HkY3E9x+zIuJJlRjkWts4P1+1RgzQCFDPogyBXCt0ZFHFakX4PsDZqqscfHiL4DSAa9X
         DStte/8qFAQNhGFt2KT39uOX/AAVbYo1xWvbmUEkwucqKfSTnkfxuBZSE4biHPvfsTdq
         6rgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447040; x=1798051840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIrmrL7ehyKem0LaxOxwnM+rKOAO7aFpssxLKYUtJ6A=;
        b=yvjgZK0BCncASURpq6NS1Gx3bGbxDCbEXO0V9CLuTouqsE+uDDdtje3IMmznWU9fk0
         JkotpUNJ/2IxLFepyUfuBVxWjhXrjr5NyTI7wA8FrYfrmyeu84lvrlSfA57ZQY89H9B+
         EcRekMW2p3L2pi9KP0nihbU+FGhq12Su3aIg85day3sk+e8kVXpXA2s1SEV1nh1VD3PP
         LF4t0NSGPsGcpwwgu0EOgGNHPgme/f0i3k3yFG+7oJUskYG3w6JJfYkgQVR7i/ggv+zt
         A0S+lJ2K0a8Oa21T4Nqafu/YXc1ysP0ztVLNKnL2eWFa0kgZygkVfTcnan5L5C4wq9rn
         Xzsg==
X-Forwarded-Encrypted: i=1; AL+hErF3QKnfcwTVXgZOj1jhCQEOKGnDejrLhnrDco4qOeADV4Y5qswu8hODvcry6tngZxvO8jSAAyNqLXw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmq7f7Ux7gQwnFwvcLgnoojWIDsmuyWgu2G8dhg03DvgQCeX3l
	JuOSaAxlS3jLuvUqfIUP4sWfzg+cxIFxYbc8sltUN+EWePfTp+tiLZcQ
X-Gm-Gg: AZFdTZcXYww5R1Ws8GknAasLdkaOS9mrlFawljun1LuALo4mnluTEsB72+BcbQ5dFLm
	FOeS9rH6xqSNcHDJ6Y0hO031uezUdtmsojtW4YeAZewUTR/K8oE+NbTaw4mdnMZRq1hPhc+lUka
	awBhKSzx6eNCBc0B8j1sQsF54q5AYPC2Cuch46gsvDMeh4P/zTCvDfzitUbRPc42epFuVEozWjB
	Bscn97nSDEuakF7+AMvh8/LUKSTVdBe1I8Cc4nx16nUEB/KOyEuAHW4Q8BlMKW/56tHg2/HhQ3f
	I3RioVzs4r/dbprPjH1TPE98mnTg9YOI7D6AApxy98F6RBcuTNhz2m1CHGEoPfU186cmeZsVlAJ
	fIR5/eze9Jl1ArXuIaqaD+rzmeVcyFW2vMRP0UBUEasI0KV+XurR0huB0NUh+CkuIGgAOs5qNHD
	bIGcp0zTEJmgbBDP8/5kNxFwzZkult8xiTdUriboP71cjgM8Aww57P/UMjF2yNHU2SsUXlcL7ed
	tRJIdzIz3gKXeu7gIDn6IdA6+b+M1zUeLRkGVaQdPllR3RZF7YDMo9kPs4Z/ckv8Ps10eOkHkHu
	bCAhm8OAQdWKn9DdYI1PGFEKopJVqaGFUucnuYpaPwLOcQwbg13ptiGdXf1fRhCeB/u+UBptbC3
	L+5C+6Da6kJUMAxX3PNER17Hol02S4JdGDwOlAB0yCPN5jctZbxs=
X-Received: by 2002:a05:7300:e78c:b0:386:a520:1029 with SMTP id 5a478bee46e88-38a575fa8ffmr4452974eec.9.1797447039734;
        Wed, 16 Dec 2026 10:50:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:39 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v3 0/6] HID: hid-lenovo-go-s: suspend, resume and RGB LED fixes
Date: Wed, 16 Dec 2026 10:50:30 -0800
Message-ID: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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
device half configured or still reachable after teardown, and the
brightness callback can be reached from a context that must not sleep.
This series closes those gaps and corrects the reply handling that costs
a needless timeout. All six patches are fixes, each with a Fixes tag and
a Cc stable line.

  - Patch 1: Stop and close the device when the configuration probe
    fails.
  - Patch 2: Mark a reply as stray only when the wait expired or was
    interrupted.
  - Patch 3: Cancel the setup work on suspend rather than disable it, so
    it can be queued again.
  - Patch 4: Queue the setup work again on a resume that leaves the
    interface unreset.
  - Patch 5: Register the RGB LED callback as a blocking brightness op
    and close its gate before the transport is stopped.
  - Patch 6: Retry the MCU queries when setup fails, with a delay that
    grows on each attempt.

Derek J. Clark (6):
  HID: hid-lenovo-go-s: Stop and close device on probe failure
  HID: hid-lenovo-go-s: Mark an orphan reply only when the wait expired
  HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
  HID: hid-lenovo-go-s: Re-queue setup on a resume without a reset
  HID: hid-lenovo-go-s: Use brightness_set_blocking for the RGB LED
  HID: hid-lenovo-go-s: Retry the device query when setup fails

 drivers/hid/hid-lenovo-go-s.c | 272 ++++++++++++++++++++++++++++--------------
 1 file changed, 181 insertions(+), 91 deletions(-)


base-commit: 52a657c482cab1c8054ed1ed5acdfe5f7200bda3
---
v3:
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
 - Return -ETIMEDOUT when an ack times out and keep -EBUSY for the
   suspended gate.
 - Flush the brightness work once more after the class device is
   unregistered.
v2:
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

-- 
2.56.1

