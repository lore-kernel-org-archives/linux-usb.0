Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358379;
	b=ujhnCBAH1mciDH9SvfS5Eg3m06978pDR+x4PfZltp9jj9tCid98ThVBgv3CTGhrUc273
	 aReZdJ2l4ITJUnJEAQQYLIA609QdfEenSM+dNLk5NMCPYCqSDzmIzbuFv2THnHZH34weg
	 hnDwV3SyVeSnE2aB0FnEdGDYl4CpuiAwV4BpBubx5AMRFgpmy+usoN+eArhpm7pzZx4d9
	 jMeUMY8rsuwFHIoDkZIzaVXTtu0NDUb36MGwOdUkWPeFrYioWGeB1mJopqzegqY5Y+/gD
	 EEfihSlZ+j/2q2jcccCDLNd3gH2tvpJT0gYQBOO1aVo3RWzV3ngFYP5GlnL5XYZDwGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
	b=4wfqyD+n8fb1H3vfjhfexMJmV39Bu7ymOUWUdHsHLgmJ4P9iw9BpPd3Prx5EyTNl9R5H
	 Se1HWNnuwqXKFLPlwLfaKLmb/v4q3/Ym1wRH8s5xqPJ9J2UyNGjeuQMorxJITqOWVOlRM
	 1Ls64HzjNqWxWUAECV6kRfNF/8ZLjCtz15DK63BxGzpEEPZv5x+XavzANZEMu/iDtOkJc
	 +AGWI+5O8oIdlvkp86vD7U5GPbwT3mNv6v0qAtkItDJfUMrInuCBdc0hUKhYcMCsIaUXr
	 KgW3OVCJXQiWexgBJG9/tpBAoHp2BZ2ou9wRnN3y59H6fPXggi+oXszrT97urD7gBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a0H1du;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984B0606A692
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 18:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984B0606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7a0H1du
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1050813c88.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 10:12:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358379; x=1797963179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
        b=U7a0H1duaqYd/EhepDZShzLPcTaKSkMSlVeaFjC2TwHMhuZyczRtZASTlfTMxmwSGR
         NiGEKCaliDv1U5u5cvpafpSbh2SEWFPswxu0+U1r+kl22saVCMnzQo1vt0RHToPdV4VD
         CxWYiYWupP7+Tu8EV6FsWHtJ/7SxhND1hyu1aoQLBzgRPf5NK75DJsPcU5fzCZiPGH1R
         XJLQFHs5qbmK+d3Xe9E2PiITI5J0A3lJ2c4dDLaIvS7mROB4QLpeLFPXXwtPepZ7cEs2
         dkfoU6gkCBkd4323rHQn9C9dGr4vjU9kRSDXQXZIVr4DxRzDI+2XwcFzYPeKJRrXgRUW
         tplA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358379; x=1797963179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uH+j1VTgDhXXdENpFRaeEJn5X29dlB2DZHlyNSBgjSI=;
        b=WNcnUezg+xxHanAL+PCfJ9TpeCbjBC6sl+rmplmqBS2C3y8Udt2nlO/7dzJNqeL0QF
         4YsUgWrgCLmjyiNjXn0wIsrQypOb2UfySq5QJcItOwVMSUUiZZ3XiWdZhS7K4cPqIvCX
         n9Aksiozu6BsDi2eS2kMf2WQly/YlOzisMQce1BY/00cgzfPypIbYDcnzY9j/oIamXeg
         S18LFGfwNny/ILE0TpKoj1Ehn2vCrRVergSyVuR9qe6G2xpRS2W0TrWShuO4NKVmt5wr
         gLDGTvsmu+INft3Q5Uohe85HLe0RRlL/36Ye5oo0CXCLvfU7LtXPqcRUdBsVXTLdxJv5
         kUJQ==
X-Forwarded-Encrypted: i=1; AL+hErE7GC6gkxS7zrOIGRwb1xM9Jz7TAPevwxlWl3E0J6jpL0DddRDoph7BMWB755r5gHHWV5UNXsxna8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWHEM/uT2hLLJy+7zD9+dUMnzj3gTJXjJeE2Pxy6lUr3EGOg8R
	eZgSk11RHMxU+lMRTX8QkOb5ReqWO10UfGueCduj1CIU8sLawz3jTfF1
X-Gm-Gg: AZFdTZfGSAPyhmeMW2uAJf0RuZPR6qr5mrnw4W8jLL3J/gYV5m4phHSCgrJzK0u+7Cs
	QIkBJSLqNnefkSn+W/DOaJO6NEoM7431FoLWj3nuZMKXdMvbdaxYZ8tG5JxEwL43GHOGFFiDpYE
	XB28suC5UyX6LA+qh6NEd3ayL6oOEM03rkmeKh2vrUvi7ZAX0ZBMerPxD2S9HAG/kkU9zS3iMZL
	wLGSGG5qJ+DcMmTgaEH608am/d6h+1bUcOOysYssfgxIx0Q9HNm2AersguKp6zIIYmNXn0WcHAr
	IIQoj4o0MJPfrzWaVt/7YDeGzlHp3xmQaye0P4AbZQ6YXwyxnttrAWlIto7LFBEdt8Na1qT0Pjn
	uTKWIq5v0fuAusWgCXjaDA71HeF5ZiuiuE4OMO/ifsllcCDxaXq+3vyKASMpzioxTOXLLB3Axiz
	hDSWjKIdKKnIoe/yTxWUlpHCJ+1GF8YyQDXFFEaWpLSPBs4ya1EDvlDXURMTGv8DkLIv8VgHHgB
	drgS/e6OvTUqKzIViT4/5eJ+bb2hbRmpUfK4K+XrqodFwo3NIf8MrFtdNIiBVFyodNV78kdy/Z+
	dMKNJgmbdVmgfBpHfH/u6BLosdhYc5VZBoWP3ZOVZxo5L3S3YJuBlBKNU5qQ0Jqs4hK/Re2vNcu
	jc+UX38sK3toHfaX+SbTWnXVfIBzW/g==
X-Received: by 2002:a05:701a:8148:10b0:1b5:aa3f:5ed6 with SMTP id a92af1059eb24-1b85c855374mr227131c88.18.1797358378610;
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm5156393c88.3.2026.12.15.10.12.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:12:58 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v4 8/9] HID: hid-msi: Defer RGB updates while the MCU is suspended
Date: Tue, 15 Dec 2026 10:12:50 -0800
Message-ID: <20261215181251.742256-9-derekjohn.clark@gmail.com>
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

An RGB update that arrives while the MCU is suspended, or is still
coming back after resume, is rejected with -EBUSY and lost. The sysfs
store has already committed the new value, so it reports a setting the
MCU never received.

The queue worker now retries. A busy return re-arms at 500 ms unless the
device is suspended: suspend owns the drain and a re-arm would survive
its cancel, while the dirty flag replays the state on resume. A failed
write re-arms up to three times keeping the flag set, so a dead MCU does
not spin, and the retry count resets after a clean pass. A store that
raced the work item start and lost its re-arm is picked up by the same
path, which also makes the commit attribute's -EAGAIN refusal temporary
instead of permanent.

After a resync the re-read returns the MCU's ROM profile, not the user's
pending values. While state is dirty, snapshot the LED class values into
the driver instead of publishing the stale copy the re-read returned.

Fixes: f27e2e3c80ed ("HID: hid-msi: Add RGB control interface")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-msi.c | 42 ++++++++++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-msi.c b/drivers/hid/hid-msi.c
index 33641c3a70e5..49e09f9b09b6 100644
--- a/drivers/hid/hid-msi.c
+++ b/drivers/hid/hid-msi.c
@@ -380,6 +380,7 @@ struct claw_drvdata {
 	bool rgb_enabled;
 	u32 rgb_gen; /* Bumped on every queued update, guards rgb_dirty */
 	bool rgb_dirty; /* State held by the driver that the MCU has not taken */
+	u8 rgb_retries; /* Consecutive write failures by the RGB queue worker */
 	u8 rgb_speed;
 	u16 rgb_addr;
 };
@@ -1597,9 +1598,33 @@ static void claw_rgb_queue_fn(struct work_struct *work)
 	}
 
 	ret = claw_apply_rgb_state(drvdata);
-	if (ret)
+	if (ret == -EBUSY) {
+		/* Suspend owns the drain, and re-arming here would survive
+		 * its cancel. The dirty flag replays the state on resume.
+		 * Any other busy source is transient, so try again.
+		 */
+		if (!READ_ONCE(drvdata->suspended))
+			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					 msecs_to_jiffies(500));
+		return;
+	}
+
+	if (ret) {
 		dev_err(&drvdata->hdev->dev, "Failed to apply RGB state: %d\n", ret);
 
+		/* Keep dirty. Retry a bounded number of times so a dead MCU
+		 * does not spin; the next store or resume picks the state up.
+		 */
+		if (drvdata->rgb_retries < 3) {
+			drvdata->rgb_retries++;
+			mod_delayed_work(system_dfl_wq, &drvdata->rgb_queue,
+					 msecs_to_jiffies(500));
+		}
+		return;
+	}
+
+	drvdata->rgb_retries = 0;
+
 	/* The write clears dirty only while the generation holds still. A
 	 * store that raced the work item start can lose its re-arm, so
 	 * close that gap here.
@@ -2037,9 +2062,18 @@ static void cfg_setup_fn(struct work_struct *work)
 	 * event already see the re-synced state.
 	 */
 	if (was_resync && rgb_ready && rgb_registered) {
-		/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
-		guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
-		claw_rgb_publish(drvdata);
+		/* Re-read dirty after the sync: a queued update keeps the
+		 * user's values in the driver and LED class, so snapshot
+		 * those instead of publishing the stale copy the re-read
+		 * brought back. snapshot takes led_access itself.
+		 */
+		if (smp_load_acquire(&drvdata->rgb_dirty)) {
+			claw_rgb_snapshot_color(drvdata);
+		} else {
+			/* led_access before frame_lock, matching claw_rgb_snapshot_color() */
+			guard(mutex)(&drvdata->led_mc.led_cdev.led_access);
+			claw_rgb_publish(drvdata);
+		}
 	}
 
 	if (gp_registered)
-- 
2.56.1

