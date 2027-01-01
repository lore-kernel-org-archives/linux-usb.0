Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792839;
	b=YGR+JSQ//RBvLJiRA19z+orIntHh9mIpZIXirreXcUCsoNvlVjbLGt+wUbJzH4CORjrG
	 lxoGwJprZ6fKEHNsfZ9XKwgbMCNL4Mm/EHZhzCxDffFmcvXlICMzicLBOybrgFACrj/h3
	 4ig17GTl1UidHgOhVnuqLIAy8KiOKfroQkGyl7hApSorPKnLZvwQtj8zZdTqq5KVSKKNp
	 mrP7R7EV4YKz/5hwComgsSyB2D9n/M4NpSKPYdTO3wLw6pMR0hLh/9r0Di9cb/kh16cTA
	 Fhu8Ea0qdZOh+UAATv8fiTFz7/HHhzxiIxg6J3zarom0MJKwzBdnH6sJnjYe8bsjOQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
	b=pbW2/+Nf8NI5Te2b8TLlXSSd9oLpUSGDt/mqT/qXuH3CxOhV9Ud6LoNu5MyzSWNcjdag
	 EuSS3WUuDl+suGICQBI1+cUW6mIRismC9BbzkjfNmNAubpmUBu8weqKo1jymaQBlOZabD
	 G5JxrNgyg3mRd0Q7hf4qmltWYmCTnCzAYm5d3GBWvMv8E8HLDrvErVk7PkaPdR4fBz8bk
	 47IwvczA6ltJuF/p1BK4LmmqwHZu6mWS8Jd0QJ71kkFI28ejzSTcAE1zzjBFRTWbnn/xt
	 JUQsKhPPiJPS0vjgJsavzB9LTG3M5GFV7ygxy6LfbePjMf/mAU4Nsnwh46LwcUA4ORw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9F19606A68E
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9F19606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KUfsV5bD
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso2199160eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792838; x=1799397638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=KUfsV5bDV98Z2aHthU0fm+Qm6d236yVivpid5wug/iwAJufD+f1+xO6N3CO/Hz1Chd
         HcFg1Qfi/tpB+ya8QtSOuC1Eu18hFGN/4sVTVcmy7+Zlb9dAX4gOLQLvuuCIVQqIhzJ+
         LRycdSk450Qd6aG4trEkKXxmGPIvSfXXW5vrreprGDikJ3/wQg4Ju8mRGQyAjhdp/TeY
         v4UOW9jrPhyV31aTBSUahxUa6f0OOBuKzfllVVAb2bol+LIq8gZ7CnaKWdbihT6aIvgY
         1KRdfisoDjUVzuZpFFF+Ty6psnqG2poT6xK5U6euJJ5R0soH5TgnkNcBgOxYdm+Xcm8B
         qrYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792838; x=1799397638;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8lU0ni9LWBFxTWRCRE6TkgmcQtuO2M0KzoEyl7fs4I=;
        b=b05QXorGO5L2HGe1tLd221p7jTAoJmn2xnqrmVSjwXz48zgGT6VJuQpIcttdMIwebj
         spjgnN8PTVmiFMHXF9fB+KbNrr+tHj6MYlX6iqrkFkgEFyT9mvcIoqTtXWbt2wWnIO6D
         2NTmERdTOdvuSifPUDTpMxPYhiNAoz5OABtVwTe6VtmFEm0P3O1JqCITe19tZtJKlrl4
         U+vKMOwc5/9tWX0p08jhmp421Gf2pfoIb6bAaYyzwpdfUcGRJoHdU70iBX2mczgSOkx3
         CBPOcn7I+u0w49H5av/+Q6A/mikfhQV/nkTue0AHYy9sp1hqL+8XWkqLXSvYmAo3167D
         0O7Q==
X-Forwarded-Encrypted: i=1; AL+hErFwrK/c1GV56B/xtgU3SYyz/vbi4Onou1odUypvzuuUq2ofFszegPHpBDLWA0kI1KjjYMMs4gywqCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwbhZohe4j3/FvOQkKJtMIEWF3eoobl8wkk8Sn02TNhrhM+PEw
	aOqqvRjqpIGG/zRQYthMRfmwl8WVtwbbkHmzZ+yAR275ez5K84hsgl7W
X-Gm-Gg: AZFdTZeQ9xR57L1uv0eEVkCpd0SzUs8/t9+xkmNdyJQ3SgimE4ah9+R6Stf6gGYFjJa
	50FO1VwQshfLCUP49XS7sdNJPynJbKiptvFwSu0daJxTXYpps4PpbkccoPq2vkhJj5DExD+abOa
	JhvkfUc77+E9vcZXezo/vV8KMwBhgLTVvGW6+X5n7I4vbEwYyTaB5Xlo5VbZqak1p3+CLOkssLD
	Pnb2EY7F3nwr/Si53i/KH5HPHjh94QINiuFYa8In/i15LtMt9qdUjJaW5FRq3vazg7xPql9o7+0
	x6LB0yqIIztuirS4bxX7rjjnRRRbk+MrRLlplnXxP9KYkvln7YjR3lyJLt7/+X5hCU7cIIxSA20
	D2J0/YHdEdWP+O4zOqvoasesGCE8iNfq9aYIvKdtdEgY/2q51dEZfIWQtKlBTTH3C7Hk0VTQcM4
	sa1ATyEZQSk1YFWe7JncvbZTqdnCiYK9kGmtTJK2gFKSIioP4twkHGLQ2dig8b6nFFiXL2Qxw2p
	DoySJBwJinE5afsRk5f2HR8gyhamXqaiWpC46FarDYx8u/oI1BDeOV4yDuR/ZLM6+u9Km107Abh
	y+iS7xvO7+vhbwXgCxW0ba+vv0jdbz5cvOEbIEyNJG7P7ePD3m+ivJWJ684oviwALZ1CqMyc7uD
	oi4PMHoTtEtgC85rw0DJcWlbDVzwR/GyMblKHZ+ZqX1jnPUneuE7v1Q==
X-Received: by 2002:a05:7301:4195:b0:375:50d9:474e with SMTP id 5a478bee46e88-38b148088dbmr53584806eec.4.1798792838221;
        Fri, 01 Jan 2027 00:40:38 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:37 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	mpearson-lenovo@squebb.ca,
	stable@vger.kernel.org
Subject: [PATCH v4 3/8] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Fri,  1 Jan 2027 00:40:27 -0800
Message-ID: <20270101084032.2345285-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
References: <20270101084032.2345285-1-derekjohn.clark@gmail.com>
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

hid_gos_cfg_suspend() calls disable_delayed_work_sync() on gos_cfg_setup,
and the driver never re-enables it. Every later attempt to queue the
work item fails, so hid_gos_cfg_reset_resume() fails the resume with
-ENODEV when setup had not finished before a suspend, and the
configuration attributes and the RGB LED never come back.

Cancel the work item instead of disabling it. Teardown in
hid_gos_cfg_remove() keeps disable_delayed_work_sync() because that work
item is never queued again.

A re-queued setup can reach the RGB path with the classdev already
registered and the attribute group missing. It would register the
classdev a second time, corrupting the led list and re-initializing
live locks. Unregister the classdev when devm_device_add_group() fails
so the next attempt registers fresh.

led_classdev_unregister() leaves brightness at 0 and sets
LED_UNREGISTERING, and nothing resets either on a re-registration. The
cached brightness feeds multi_intensity writes, so a freshly
re-registered LED stays dark. Initialize the default brightness just
before registration and clear the flag.

Fixes: e69b64d3d75e ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecdc..fae871031896c 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1594,6 +1594,9 @@ static void cfg_setup(struct work_struct *work)
 	if (rgb_registered)
 		goto update_kobjects;
 
+	drvdata->led_mc.led_cdev.brightness = 0x50;
+	drvdata->led_mc.led_cdev.flags &= ~LED_UNREGISTERING;
+
 	ret = devm_led_classdev_multicolor_register(&drvdata->hdev->dev, &drvdata->led_mc);
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
@@ -1605,6 +1608,8 @@ static void cfg_setup(struct work_struct *work)
 	if (ret) {
 		dev_err(&drvdata->hdev->dev,
 			"Failed to create RGB configuration attributes: %i\n", ret);
+		devm_led_classdev_multicolor_unregister(&drvdata->hdev->dev,
+							&drvdata->led_mc);
 		goto update_kobjects;
 	}
 
@@ -1637,7 +1642,6 @@ static int hid_gos_cfg_probe(struct hid_device *hdev,
 
 	/* Device is hardwired and name is guaranteed to be unique */
 	drvdata->led_mc.led_cdev.name = "go_s:rgb:joystick_rings";
-	drvdata->led_mc.led_cdev.brightness = 0x50;
 	drvdata->led_mc.led_cdev.max_brightness = 0x64;
 	drvdata->led_mc.led_cdev.color = LED_COLOR_ID_RGB;
 	drvdata->led_mc.led_cdev.brightness_set = hid_gos_brightness_set;
@@ -1799,7 +1803,7 @@ static int hid_gos_cfg_suspend(struct hid_device *hdev)
 	if (!drvdata)
 		return -ENODEV;
 
-	disable_delayed_work_sync(&drvdata->gos_cfg_setup);
+	cancel_delayed_work_sync(&drvdata->gos_cfg_setup);
 
 	return 0;
 }
-- 
2.56.1

