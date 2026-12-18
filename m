Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578854;
	b=xar01JCgPwtmEc80rwCEKbaoJFGz9boKRFYcVe4iloTnxsKTZT7Us6jHbLwDoabf6BeH
	 xVk6dvtuuUDzWkDuBiWLDpKgdQu1LD9XE6P/dAjxYN93+w/8xSVAm6e+o3BegNzjUl/Le
	 oyPGs7OCgMPmbVBXhldqO1NwagW1WinN/uZ7yMf7sh2SLVnUrOlHDPoQcu64RXY8CDyL+
	 Xy9yi18RP7QDsiYHKMxFt4gaceTTWc21pnoz00idiRn5wWqHqTDAmjzkyvBr0BRwEK+yj
	 p/fY7YQmsirjmj376wXtZW9uEAyN7oTrnsHVimUUDw5IWCWxa5s+1IC/n6fcNgG8r3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=96lEyJpGj3xmjhHs0Bt6l21sih5NBPlRh/XBbSftguU=;
	b=YsuQXCtCxXZy5MM+rrcTAOgL0SagLHaFkCY2aXzZ2QWhe6MFY35AJfcTj/GqYbIFROhq
	 Vnpq4fjlafYs1FgJieCb8THvPi8oMOqZ0w4i06ozQ6UiyUwIK0GtS6Vewp9csjOWI7KJC
	 LVQ4zmyyqF+mHvr4DM+2+hxnzauwcMEIIHhY9DHXFxBMABNXXxeLUXSX7K8bVgOZ1k53C
	 E2ArWeXedKZsjdCEbbwuKjnDnoKxzjrp5+QtIl0ggpGqDZwF9y4Ash5X5Q1tXV3pKjUFQ
	 UQiLY+CM7IR1g8DT+BML7l0SdPxFWPTzV/OHjzHkniGfK+Ef5dBlhySDfSweZZG5RhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yuGMcVjp;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A44606A689
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A44606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=yuGMcVjp
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f53ee71e36so10054685ad.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 23:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797578853; x=1798183653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=96lEyJpGj3xmjhHs0Bt6l21sih5NBPlRh/XBbSftguU=;
        b=yuGMcVjpRf8YzT3ee7J9CT70fwOKStB+Bn21a3EV3t4dw6YnEuiudRXCw2X8o5QhT9
         FGOFUI+FI8B9xZjsh+kAlRBTh34mz+bQOoOmY1bSNNgTQOQNoSoBBggpn+nrCBTptKYp
         mxpI6qPWf1pN2MqSMru88Cc3BOk6LjbR/xk6uzqygwtJDfOB3F8mj7F7xlKff0jz8gMm
         hymECqpJ297LAx6L464FHLNZjMNzCH/fK30gakKEcAA38r/5aKrNFWiR4rvmIFU7GgzY
         TZ1kRBSHHQTLCxzph+IuwauCSgnrYOxqSpsSFxMQs+wVmXN0zFcrtDbxZWzjFR6bNQ46
         0Syg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578853; x=1798183653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=96lEyJpGj3xmjhHs0Bt6l21sih5NBPlRh/XBbSftguU=;
        b=xlD1wbOskX6hnFCf3YvBvyuVGqnI9EmLTUg86bdQ04oTikHlQIRpXfZ3uhg8wGdIed
         pF2anmm3vLEClpPGYGGlkU6k4tUv2uClb5yGLYlg/6oTJh6oWnhZLTndZaV3ZqdAmOg4
         tBgPmsdIlpc085wZwkJErmTk8CmXLplA7UHkyf4VWRqN6x73hipNbjYsthIXsHFBO028
         8dCfz0/y/lc2Gag74DopQ0p06y7FQvps3G8qFJGYzxgFxfKJJcQ253xbXor0w3WDHAe4
         nty0gOkrnXyok89+TvasN8Wih0caGJTcPPZloGFTEV4J7oPRjInsLlO9Deqqdv9me2ZB
         6ueg==
X-Forwarded-Encrypted: i=1; AL+hErHct3T7u0GajkCP1+Z3Iq1l4/ikuS4oAJpb3D4a1rIRz1o051afIw0fRO2UNo46UbeI3fjx1Mhr3sk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCiYNtKZizX3+L+Nc1v+PJbqyZGBzirgXqpFd1sMHwEk8lLDNB
	t6JAG7sZlRcr5M7NU3Iw89LBfWlzsHcyuhJDJlbFR83wJ3b+nUluzwaYpmXDCZsbSgqAD6a/hN/
	TxgVPJF8=
X-Gm-Gg: AZFdTZcW5MZGv1rD5lFxJy1wgoxJTKixN+64B/I6V49X5joBoMZsTJT0FGWNHSLbyhZ
	Xf+O88/O4Opbliv1YPX3uptw2QjtdE/Dr+JTVVqOLX4r4HiQOsLOCXfA+Xz7/eRwTWyugDqXZn6
	dOJ7k+LC45F5Q0DZjiUDY38aPWG6zqALEio/8xoYmMQf3JKIe71r8ChwIn9h0Ll7FATQdmaC1w+
	149suVgfnfFnape1ey//S3GzxRYWlrouSyGf6/3mCmzn+DlqrDjF2BlYDIMjDkzJDyXKtIO+eF8
	bmBSLseUvqgWu7u6PsYiBknVARzTCF6O7SreRytvLgjqNbzv1KFehf3iA2sAn0LqhLdwvtAC0IP
	0S5ucpnIg23zK7+JTW7PA7HjCW6pKNU75XygWeYIgl0k7rp+x/eZU/sCHdNGXl2EsJiK+dWKHWD
	0GZ3oSHviIY6zFaVWxPXoaE+5gpvJkJdF2vIVglWW0iI17I3v9ZRyRHYownOoPOn5GnFKy3VeqM
	si0/NmUQUs00QSEvNf1VnIfcG8Gp5im78EiRWeYil/IrO2X7o9DwRwRl/bt9uG2IQg5KkAyxTab
	meex0DSd2RQpNHmF0DrTGxkHH6E3c4O1wPuFDwRkvyPI7p4q5xPpurJdsXciVSLcXGFUDgcRaVL
	rTiBhM8L3y3BQN9UXx2qfN12n4hzXgMwTNZI=
X-Received: by 2002:a17:903:228b:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f548eb86a1mr40774755ad.13.1797578853432;
        Thu, 17 Dec 2026 23:27:33 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm90648895ad.23.2026.12.17.23.27.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:27:33 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Xu Yang <xu.yang_2@nxp.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Chen <peter.chen@kernel.org>,
	linux-usb@vger.kernel.org
Subject: [PATCH] usb: chipidea: udc: avoid use-after-free in isr_tr_complete_low()
Date: Fri, 18 Dec 2026 07:27:32 +0000
Message-ID: <20261218072732.3477471-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

isr_tr_complete_low() walks hwep->qh.queue with list_for_each_entry_safe(),
which caches the next request pointer (hwreqtemp) before releasing
hwep->lock around usb_gadget_giveback_request().

While hwep->lock is dropped, a concurrent ep_disable() (for example from
driver->disconnect() during gadget_unbind_driver(), which runs before
synchronize_irq()), ep_dequeue(), or the completion callback itself can
unlink and free hwreqtemp. Once hwep->lock is reacquired, the next
iteration dereferences the freed request in list_for_each_entry_safe() and
_hardware_dequeue().

Re-read the head of hwep->qh.queue on each iteration with
while (!list_empty(&hwep->qh.queue)) and list_first_entry(), matching
_ep_nuke(). Every completed request is unlinked via list_del_init() before
dropping hwep->lock, and incomplete or failed requests break out on a
negative _hardware_dequeue() return. Also reset hweptemp to hwep on each
iteration so a zero-length control request cannot reuse ep0in from a prior
iteration.

Fixes: 0e6ca1998e4c ("USB: gadget: Implement hardware queuing in ci13xxx_udc")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: gregkh/usb.git usb-linus (currently at v7.4-rc7,
  base-commit below).
- Runtime testing: tested on an ARMv7 NPCM7xx board running v7.4-rc7 with
  ci_hdrc.0 connected over high-speed USB to an x86_64 Linux host under
  both f_eem (host cdc_eem) and f_ncm (host cdc_ncm): bidirectional IPv6
  ping, 16 MiB bidirectional TCP transfers, 300-packet 64B/1400B rapid
  ping bursts (0% loss), and 30 UDC unbind/rebind cycles (15 EEM + 15 NCM)
  while traffic was active on both ends, with zero kernel warnings,
  oopses, or UDC errors. (The v7.4-rc7 hardware run also included a
  1-line indentation change on hwreq->req.length that was reverted here.)
- Not exercised: a deterministic fault-injected race forcing ep_disable()
  or ep_dequeue() strictly inside the unlocked giveback window of
  isr_tr_complete_low(), and a zero-length control request queued right
  after a non-zero-length control transfer. The UAF itself was identified
  by auditing isr_tr_complete_low() after observing a UDC-unbind panic on
  a downstream driver.
- Build testing: compiled drivers/usb/chipidea/udc.o on v7.4-rc7 with
  ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and CONFIG_PM=n
  (0 warnings), and cross-compiled/booted for ARMv7 (NPCM7xx, GCC 15.1.0)
  on v7.4-rc7 prior to reverting the whitespace-only line. Not compiled
  for ARCH=x86_64 or ARCH=arm64.
- Tool-assisted preparation: Gemini assisted in auditing
  isr_tr_complete_low(), drafting the commit message, and running
  checkpatch.pl and the ARCH=i386 W=1 compile checks.

 drivers/usb/chipidea/udc.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 9afffd22d697..60f82c53ec39 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -1278,12 +1278,14 @@ static int isr_tr_complete_low(struct ci_hw_ep *hwep)
 __releases(hwep->lock)
 __acquires(hwep->lock)
 {
-	struct ci_hw_req *hwreq, *hwreqtemp;
-	struct ci_hw_ep *hweptemp = hwep;
+	struct ci_hw_req *hwreq;
 	int retval = 0;
 
-	list_for_each_entry_safe(hwreq, hwreqtemp, &hwep->qh.queue,
-			queue) {
+	while (!list_empty(&hwep->qh.queue)) {
+		struct ci_hw_ep *hweptemp = hwep;
+
+		hwreq = list_first_entry(&hwep->qh.queue, struct ci_hw_req,
+					 queue);
 		retval = _hardware_dequeue(hwep, hwreq);
 		if (retval < 0)
 			break;

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

