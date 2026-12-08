Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764963;
	b=J78JuNMd4wz9i5v3+fzB9HN9q0kQj1kgvp5Gjclti5TsvEgWnbtok2X7cb1PyXKikjhY
	 CEhkgFkAH1+xGRJt/Wb5wJbslSpZQOrQRLnUC+CdaiMz4CJDc4OfZFqWSUBisrI2OI/tn
	 BjcHhO7VN4CYEM2X7sGgKISW6UDIeEg5A8/lDSdXOiGvEYae61cCPbOxR7q8cA4Xjy0UC
	 nWQclOFSRexNJdY81vSG04yIjxh6Bdyte23r80270vAMmbNvas5mrnaD9O/p/VijLEYnj
	 avnKzuYN1R+Bv+XUHNVdP3LTDiPDpcnEB452VYTXpY7SJZsJrcKml1+qAimICAYad7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
	b=Qm/f/EB47A/pwGAZt0XoU4cM2xZwEjKwvsRtvtXYLHAXEy6vT0tamS+N/IcmqpVfTIeN
	 iZ7F4jW5kjcwG8YsYGwFve0g74KaBeMjoKmZv+qzZXOiBNS3u85sn48fHzEu5s4zWGvG6
	 o4NXnU7YMTqYVLbH5BfQBuPFSbZIXkDVEqW1hb3ALNKo6EP3XcSh2DdQ0W+pkuJER7plr
	 IpVngM0HHVDLohGdaMHbofx3seRlBUeDjA5WCMnHzLLBFxcrUGqiFt+Q7C65VYyVm9xWQ
	 9d5uJPGI+X3OwA2p2JNegQMB7H92sruKLp0Xly4ipUX344ydpGt0IQn6KOjzv9b7jXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6kt8ZBo;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743F5606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 21:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743F5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=H6kt8ZBo
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso144562e87.2
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 13:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1796764959; x=1797369759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
        b=H6kt8ZBo6DErEooTHeQHSFcsd58zC/MTXpfbTQsF8x3bwjFgoa/1ZO9RW70wl15XuU
         erIz/svA2yC8s1m9vFWi6yxRvupQcks58gcnEG3wmaf587n5Ac+OSUxKDg3g5/43WnAD
         vMCogPGNUzcnyjN0BliRYxwxOuR1bxAZtNnCd0xXSVq7XDy27DQKR8hFDL0F/mcEXsYM
         d2RABr2YvN9EoWIjGAcrumDUtw6n0FQOWVvaOae0sqVmst2QULXNMk7p3QeViiAk54Cj
         eSRJoB0LHRRwrTLTcdau2v9xopt/aaNavFQ6z0FswhesSQypDEmjX7so1YPrkh5eP/9N
         8haw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764959; x=1797369759;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJdAPSJUUYKo86Ne2SIWq827Y5rUOVRrNOkmwvY2LrA=;
        b=yVpaCefuHEMOeVWkpRNu15DR1aO3hmWzKql+i7uDOy/14YLlXuzRijxKKAQPboQogV
         2vkSiJcos7jKQHNNHyEbr7q+Na4N8bX6kKjxpZyQSIf+Lgj7QfV+zECOJfwQPFiPt5+v
         SN49F4IYyBHof/jcQ+mzSTcrbOj/h4Tk8HZqaZwM8/OnfrNCBfvaJ4TTm01vWYR2TI2/
         TT5lhnZPPyQish9CMa7ePr0dVAJDPpNtR4MU1FDHrO0SyUe7FrOs6PmuZKNwj+R8moCa
         5rQkFFrYZxGZu0e2saZxR7pq/1mI5lM3xiidmaQxwqHpo+wCoCiu6QJAgc/NsA9B01H4
         AzdA==
X-Forwarded-Encrypted: i=1; AL+hErFGorKSMZxdoSnxY3HLbbbXpCyX8GuqY9DOGBcLX04nUdtxeoIE3ZRhz8rt/yO0qnZqvVxVfMSzUsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe09MhnxburruHLUJeyofQk/LYvL8N/bzgxnuLk8zgQI1WT9Y9
	5ji67Tg9TB3WNJpllk4ZnMwSdw6WzlFe36sFwrDbrXq6vVi6qfIUclilW3iSPEdsDiw=
X-Gm-Gg: AZFdTZfJtcntTQdiOzB7qrIdjSrayJVbc1YuO12e6RbGKKf+MqZh3juIUcS/Q8XxNlO
	9vw+tvcgoO4Faz9FEmia1nVuEM24CfEvm6s0g9g8e4stRfGPHnJ6p8U6DLjyTdIEpgBke5tKvBB
	Cwk35OHHp+fVgBeDPELrL5ASi9ZLXiEO8Abr4KGiShQCJPZh5NFNIfuQu6Y+0INEzVyqBOnPZHy
	H6gswl1OOfL0LDRqqnR6xg5D8aV42FDL3+0HHZthJnPVhMMUNx8pl9Y0agARy2QKKEjtBNeTQ48
	DvgzyG05vaWb/dFaZJWB4L4s9wT3hfccGViZj366w70mFawyKPUZOwGheFxn/O0GjscIt57zgdz
	yazDkz5fdzBTfPFf5Vlor2c3vRPIJOimWbesg+RkqupUj5avWwI7r/pjiwz3IS5e1QJtBF5NWhe
	X0KtmZ117Jkc6a78GEls8wkaA4Mv4U5pZkyXTTZYggkIUqS6OCCdYNQzy3ie9LHOsZWENRLZISE
	glz1TfbpIBJRLw30hBxDeCPGHKzIxYYdrDPeiuBQZ7yRtTb7Cho0OBi/3iCaPWMVdLcPGp8dpZG
	RTLC7xXSCu6gpvVsosaJIXZ4J9ZCLin5okQwlTKh2U2nW7WvTXYjJYiZ71VRNM8l4RrTSaTWAW0
	YGvNurCKnYzzG0o8Dp4tWqG7dwsLmSwHx35T1JSoeLmGSx1eFF2gS6pGal0oskcjQxCy0JrorsI
	LVlx0=
X-Received: by 2002:a05:6512:124a:b0:5c3:7e6a:2e8c with SMTP id 2adb3069b0e04-5c3b4bac099mr113702e87.63.1796764959263;
        Tue, 08 Dec 2026 13:22:39 -0800 (PST)
Received: from localhost (78-68-185-168-no2360.tbcn.telia.com. [78.68.185.168])
        by smtp.gmail.com with UTF8SMTPSA id 2adb3069b0e04-5c3b45c245csm160216e87.45.2026.12.08.13.22.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:22:37 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>,
	linux-usb@vger.kernel.org,
	John Ernberg <john.ernberg@actia.se>,
	stable@vger.kernel.org,
	Wiliam Puranen <wiliam.puranen@actia.se>,
	John Ernberg <j@j-ernberg.se>,
	Michael Grzeschik <grzeschik@puzzle.ch>
Subject: [PATCH v3] usbip: Stop tracking work context in event_handler()
Date: Tue,  8 Dec 2026 22:22:09 +0100
Message-ID: <20261208212209.3537871-1-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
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

From: John Ernberg <john.ernberg@actia.se>

From: Wiliam Puranen <wiliam.puranen@actia.se>

The work queue used by usbip is not pinned to a specific context.

When usbip_in_eh() evaluates if the call comes from the event handler
it doesn't actually check if the call comes from the event handler but
if the call comes from the same context as the event handler was first
called from.

This can result in "sticky" devices on the client side, due to the
teardown path in stub_disconnect() being lied to, and thus skipping
the teardown when it shouldn't, or vice versa.

Fixes: bb7871ad99ea ("usbip: event handler as one thread")
Cc: stable@vger.kernel.org # v4.6+
Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
Signed-off-by: John Ernberg <john.ernberg@actia.se>
Signed-off-by: John Ernberg <j@j-ernberg.se>
Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>

---

Fixes an issue we've seen in our CI where USB devices remain in the client
after the server side has been suspended, even after the USB device having
been removed from the server.

AI was used to help us track down the issue and fix drafting. All testing,
verification, and final patch was done by humans.

v3:
 - Resent again based on Shuah's request. Trying my private e-mail provider this time.
 - Rebased on latest usb-linus

v2: https://lore.kernel.org/linux-usb/20261123140902.2177108-1-john.ernberg@actia.se/
 - Resent based on Shuah's request
 - Drop Assisted-by tag as those are not used anymore,
   shortly describe the parts AI was used for in the creation of the patch.
 - Pick up Michaels review tag
 - Rebased on latest usb-linus

v1: https://lore.kernel.org/linux-usb/20260803104342.2790105-1-john.ernberg@actia.se/
---
 drivers/usb/usbip/stub_dev.c     |  2 +-
 drivers/usb/usbip/usbip_common.h |  2 +-
 drivers/usb/usbip/usbip_event.c  | 10 ++--------
 3 files changed, 4 insertions(+), 10 deletions(-)

diff --git a/drivers/usb/usbip/stub_dev.c b/drivers/usb/usbip/stub_dev.c
index abfa11d6bde7..407ac55d85c5 100644
--- a/drivers/usb/usbip/stub_dev.c
+++ b/drivers/usb/usbip/stub_dev.c
@@ -474,7 +474,7 @@ static void stub_disconnect(struct usb_device *udev)
 	}
 
 	/* If usb reset is called from event handler */
-	if (usbip_in_eh(current))
+	if (usbip_in_eh())
 		return;
 
 	/* we already have busid_priv, just lock busid_lock */
diff --git a/drivers/usb/usbip/usbip_common.h b/drivers/usb/usbip/usbip_common.h
index be4c5e65a7f8..2c91187e6469 100644
--- a/drivers/usb/usbip/usbip_common.h
+++ b/drivers/usb/usbip/usbip_common.h
@@ -321,7 +321,7 @@ int usbip_start_eh(struct usbip_device *ud);
 void usbip_stop_eh(struct usbip_device *ud);
 void usbip_event_add(struct usbip_device *ud, unsigned long event);
 int usbip_event_happened(struct usbip_device *ud);
-int usbip_in_eh(struct task_struct *task);
+int usbip_in_eh(void);
 
 static inline int interface_to_busnum(struct usb_interface *interface)
 {
diff --git a/drivers/usb/usbip/usbip_event.c b/drivers/usb/usbip/usbip_event.c
index 0e00c2d000f8..695af652c512 100644
--- a/drivers/usb/usbip/usbip_event.c
+++ b/drivers/usb/usbip/usbip_event.c
@@ -57,16 +57,10 @@ static struct usbip_device *get_event(void)
 	return ud;
 }
 
-static struct task_struct *worker_context;
-
 static void event_handler(struct work_struct *work)
 {
 	struct usbip_device *ud;
 
-	if (worker_context == NULL) {
-		worker_context = current;
-	}
-
 	while ((ud = get_event()) != NULL) {
 		usbip_dbg_eh("pending event %lx\n", ud->event);
 
@@ -186,9 +180,9 @@ int usbip_event_happened(struct usbip_device *ud)
 }
 EXPORT_SYMBOL_GPL(usbip_event_happened);
 
-int usbip_in_eh(struct task_struct *task)
+int usbip_in_eh(void)
 {
-	if (task == worker_context)
+	if (current_work() == &usbip_work)
 		return 1;
 
 	return 0;
-- 
2.56.0

