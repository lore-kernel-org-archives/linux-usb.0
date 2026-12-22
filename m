Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797978476;
	b=EnYzbt8Rgh9dMWpn7fPKo1SxLa96Aw7hxQ/ekQbvOwZ1poDmTnZy62d7u57+iL5jwsK8
	 5BmvkQ+LXTVEcZ4fPca92DQK8OitzIEKk/m4knsphP/k+2BeyqdxnvnfwkkMT7jP6suXR
	 e4r6B5bHBFUFwR0/4sl6CokIEz7ZjxattoCc+Cvicliq51cB2TvBI4d57x1uZhCGCR6lw
	 vkyI/9ypqUs1vBn25+fJSbDAAjEZdfChD/oiACFxCqkLlYhrwQYLJ/uLiEI/1UDiMU9vB
	 wTW4UM1rERNRCqC2pSYx2cHs5150MIaWZOIfbovObcILMtrP60gJehvY+jqE0+DqveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797978476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=1ScE6VpMvuC5y6yRSR6xduAgNkQFKU8lD5Ar4dpE5Mg=;
	b=4udhkH1fe2BhxylSSIvVapSMo3Ss2Vs5YSthbv0S7z65EE+NSrkSDYHGcPRx47+wGWNg
	 sp3zejiJFDKr+WHY9oAlIsYiaZllozLbXRVZs8c8zZHw2AumQ+JikNWiacU9w76oj1vAN
	 3CSjkXr4kjLoh/1OoYGvZtOaovyJPwdyx2LvUtNqTRVCo/RNnYucEgXDlnqVfGJ6NBLMa
	 7+WF1LEOxeCGjbGui5Gupg7KkBi1gSyIglDpLlW+bvn4UgFxyuP1S2/jG7SdkCmIaGbeY
	 eKfCfw5eublJWvFgdGbbmThylf636V8DlP1DkIcT1fM/iGDzvzzW6PU8Gu6iCEjsTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jKOqFxtB;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D8C606A31A
	for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 22:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0D8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jKOqFxtB
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-5824dae3648so1562572b6e.0
        for <linux-usb@vger.kernel.org>; Tue, 22 Dec 2026 14:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797978474; x=1798583274; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1ScE6VpMvuC5y6yRSR6xduAgNkQFKU8lD5Ar4dpE5Mg=;
        b=jKOqFxtB2xjsA6OMklfJhyj2jiYFeaxvqQGhZgPdZxueQtaDwH29PgKUkD1Zp5Q3ZE
         1o+XtBYjrW+5c6qsQcO2HIUoGt4ZeCoZDJhplKi0A+TonYBmjw4nivSCce/TvYYLozKz
         EXgH5I+IFUg1JrG3B6U9MkdQbd+0FjQEleFyI9p4MFtJlBHZOvgO8X//9Be+cy8rqgwl
         IGllytGjqkFC4XCVS2D84cNrIvzGV1NnjnBNbnsQzxFc41FflWZp4Z8XucPVwHiRvvya
         J6N4vLRGsy73pV1SX84r8C49jSd8tlypwqnTZjoHkcwv5PAlp+d8QanwleJkuFeH6jny
         LE6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797978474; x=1798583274;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ScE6VpMvuC5y6yRSR6xduAgNkQFKU8lD5Ar4dpE5Mg=;
        b=gFd2RGNDTTFC+Rmnt4DZES9Zi6Sg/uTvAEUpJ/SDcCtsTHRKgeuTEUZuw4SpCX3lR/
         iBDZfpCFp78R7uZqG9uVq4Nzy8E9QZlVNGv0/zNmvazCRX+WAMPVhd03TtyrFiqr6kPz
         9EonYTOgAFf7OhxYRwChh8B5RZnkuL7GKFDZF1iki2BiZZ4LuZQ0fPGCiLKGAcTsuRiz
         pJNXmxC2p7t8Oca7KEZjdrC/XKTVbTymirojSwNUj8nDhyJfwsFvPXZfrQdmj3P9UjR+
         K7t0U/o4O/0B84W2Dxv13DqG+q5oSKayG/9ikJi58Dv0JKdFKu1A+DnmdaCQOyUGUCyu
         50Ow==
X-Gm-Message-State: AB4q+uHQDJ2sbIqszGE3TmczACtUNfQCOsFfEJXSl7LGf+G/6OTPEBls
	qFnXk+6z+jkZg/B00b8VjA6lkutN92RChbCJcsXO//GL+ca/Xi8N0l1/22039mRYAEUsiFsDywK
	gFuuwJZoBHLJ0eGpv56MX3EEAmcVAQ38APNhqg2Ih5iwRXtFYQPEK7JCPZKpOArodbvjxIxdjqu
	CC8S+TFiqg6HKsNU4L5x+F3ydMSjcy5WMBO4wp3YzsDHdI2acsqCG1XstwmkzXSrSyS6qdcs6j
X-Received: from jabay34.prod.google.com ([2002:a05:6638:4122:b0:624:e10c:c439])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:f05:b0:588:840a:e3d2 with SMTP id 5614622812f47-5892dc95ecamr3335413b6e.41.1797978474213;
 Tue, 22 Dec 2026 14:27:54 -0800 (PST)
Date: Tue, 22 Dec 2026 22:27:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261222222753.3523054-1-zhenwenliang@google.com>
Subject: [PATCH] USB: iowarrior: fix hang on disconnect with a blocked reader
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-usb@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Johan Hovold <johan@kernel.org>, 
	Jeongjun Park <aha310510@gmail.com>
Content-Type: text/plain; charset="UTF-8"

iowarrior_read() sleeps with dev->mutex held until a report arrives or
dev->present is cleared, but iowarrior_disconnect() clears dev->present
only after taking dev->mutex. So a read() blocked in iowarrior_read()
holds dev->mutex, and disconnect() blocks hub_wq until the reader is
signalled.

Clear dev->present and wake up the waiters before taking the mutex, as
"HID: hidraw: wake sleeping readers on HIDIOCREVOKE" (7cbf63b54471 in
linux-next) does for hidraw, and kill the interrupt-in URB in
disconnect unconditionally, since release() no longer does so once
dev->present is cleared.

Reproduced on next-20261210 with an IOWarrior40 emulated by a HID
gadget on dummy_hcd: unplugging it during a blocked read() hung hub_wq
in 7 of 7 runs; with this patch, read() returns -ENODEV and the
disconnect completes (3 of 3). Not tested on hardware.

This problem was found with AI-assisted search for siblings of recent fixes; I have reviewed the analysis and the patch.

Fixes: 44feafbaa66e ("usb: using mutex lock and supporting O_NONBLOCK flag in iowarrior_read()")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/usb/misc/iowarrior.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/misc/iowarrior.c b/drivers/usb/misc/iowarrior.c
index 53e0e68682b6..9db38eade4b0 100644
--- a/drivers/usb/misc/iowarrior.c
+++ b/drivers/usb/misc/iowarrior.c
@@ -896,19 +896,21 @@ static void iowarrior_disconnect(struct usb_interface *interface)
 
 	usb_deregister_dev(interface, &iowarrior_class);
 
-	mutex_lock(&dev->mutex);
-
-	/* prevent device read, write and ioctl */
+	/*
+	 * Prevent device read, write and ioctl. A blocked reader sleeps with
+	 * dev->mutex held until a report arrives or the device is gone, so
+	 * wake it up before taking the mutex.
+	 */
 	dev->present = 0;
+	wake_up_interruptible(&dev->read_wait);
+	wake_up_interruptible(&dev->write_wait);
+
+	mutex_lock(&dev->mutex);
 
 	/* write urbs are not stopped on close() so kill unconditionally */
 	usb_kill_anchored_urbs(&dev->submitted);
-
-	if (dev->opened) {
-		usb_kill_urb(dev->int_in_urb);
-		wake_up_interruptible(&dev->read_wait);
-		wake_up_interruptible(&dev->write_wait);
-	}
+	/* release() no longer stops the read urb once present is cleared */
+	usb_kill_urb(dev->int_in_urb);
 
 	mutex_unlock(&dev->mutex);
 
-- 
2.98.0.rc2.307.g244b56dba8-goog

