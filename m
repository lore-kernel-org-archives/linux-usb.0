Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447043;
	b=BIr1rujADexjqCpudkFZ+LNHvLZUN2OQc96fPBX2yszUYTIPbfiltEqr9vOGSRaLiHgA
	 JybSRzDLvOIMPHkAvWO7RKJMvfwXkfCQN1AmzWPBwkzh4nBJopRCU8krtu7oEK6j6v9UD
	 sBor2BVlVbKkujrD0qe5vsBwJ7W/Hzd6aW+xSGOUF2jmRqZ5G1WdZB/VWTRUcyd71ow96
	 QUZU90h5DmjjVd7y7AHmFFIRn4XEEzaxYbq1L/m6wSVEd8J78JGPmftewd3lzVugB1dWC
	 tdI99joZjfy9WUaEZXZO4Htf2kuGPFTK5dV4WBA1H8r2j5HzXvybXNvkLF7wNhWiZlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
	b=r5uORhUTUqHNu43KI/dtTfG919zozpfDqlRyOzN0ilCb1SYweX/3izQt886aUmcaqsYP
	 /UzGPFaZCHTuUhxHDkdc9nS1C4dBcm6gfHPrQDHGIv3mzZyVhNRQ/AqpzV/JrNCo1n66c
	 jB9mzaOjEHBUDgL2qs/h0K4c+nCqgej3Wt7zN3IZ8bDSsy5CB7T6EdpPjNCt2Q6ChmQ9r
	 spAIb2t3pyrJENQSB8xeWNjbdnKrU/4mlkFXy/Cv6uTPjvHY3lv99WLoSggRxJRbWcP2y
	 qQiy6nf+RRv11n4tKNhb7ZLYJywJQ3lDe0hp/TG5jyyf7OpOJFPeaABSagcFzcsgBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k1DfZ/CO";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7065A606A31D
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7065A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k1DfZ/CO
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5418912eec.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447043; x=1798051843; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=k1DfZ/COhhjYjxiP94lE4uGdTk2ZgHU2lBZhTFW9yCxMqCdSlCMmlm4DK69NDVhDhX
         ItZ27jRMDYe0hF0lNXd+ah3P+Im92rorlUs05jwmRjrd5n2qoGuv1kVO9kTTFeq6b+pR
         e9Qc0v0ixwgXq5pnQHHZMIo5+TnTDPOkvZHDgzLfqYuj84t+aSa0fgaA+b/rgo+5oacH
         OQm5an9z1zHcSImLxx6lyHAZITxwIuoduttXGyTP/7G4iBop3qATB4QRf2TtR0SA7qDi
         Hva65Sgx3oW0O8qPDPqZLWeZacxkg+mebhkEC5jzWnhOiiXhtPLG7oCvkFMwGcBtF8IO
         cI1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447043; x=1798051843;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zKCzv9dVWYtGVzEeLkVkgvK/cZGhzA1WKlBoNILJMWM=;
        b=A3t6MzApwFIfODcFiDN9Q/o/SYqNoLb1TfueNQwlTNcnVRx1UILSsGL6vaezNYqXKo
         VwgTJRXokgeTDyi54JqixZrgEZ6a1MetdRC7xPTJ65Pq0WHgqcy1dQ4gvFOgp2BxJa0V
         zQQvi671XZAEcFZmj6Xw4KXrtMX61yUJGlCL5w/g/7E5qxmnUJVJbj96oMuSbKy6rpes
         uvKIDhdFFHw1a3pm7QWwwQZz5sy7eJGdZASFHUsiE+6SxcfsSAx6SbT1DWLi6ZdTZlbm
         j5NB/OeO86nfK/T6BJFYbhVVD7UnzA1f4jOCGW9uPTiLc/MU0WBitOfXCdEEwXUyeeE+
         fFJQ==
X-Forwarded-Encrypted: i=1; AL+hErHvkl6ikU4ritiz3oHPTqf4gioMq9EpFDQmhVJeEobFn7i27a15wISjm8qb2pRXl1TMcFNrerSzQV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHj69OXVAH29zxKa3vmgHf4BT0MY635ROiIcJFbcxqGR61IglIN
	z7WjhL1KEkvqEmSTMElXSHWDIXniTK0pvKw0NWKVyiC1Mp8JIJUfw0Pm
X-Gm-Gg: AZFdTZdB5xfo8GxjWEZG4g5ZsXfr/g+16eqBvB7ruh5IzzRLvT3jLF83Whftlx8Rb1u
	/ohf2fvlDMZA3jO8J8Zugk4ZZbyB69e8NLjqIGeGqCIh6y4djqgj/xmVwrA6X06j/0g3x+mFJox
	6xSw7MN/97I0UrcElMqTNDDhp8N+emBIWA8fBMg40/UjsZ57ZsRF0mMWAhIl02ocmFEx7nCtuE5
	nZjgHKoFagEslbRMoP3DVTRtz/3T8aUZHXCWhYaIVbpTqW1s8+eCTRt5aAqyfAEGp8Mhc1y2Lij
	MSco6xZ2jl+JrsY5wzorrEtpcqkly5Cf15Am3JdcxpOuj7c/EYHBUM6hhrgY1baUa8E0jtPx3Eu
	mdb+qkQ3VbqvTc6PoCUBPM9AlFMTNJ+eucD/CnOZZ3/HHYl5dNFjxxzOsPsALTbc0tSXzjw6Gsu
	dbW3oILPEB5YBuZc2Oo4chSNehoPCwPP24I7mwFP2SJYfgARrQa+XLFJSB3Op8iyE20dJlpoSgq
	nteYj7RAPz0plfCXndxM/i8JQkXPp5X9SohTRJ1+FzQn4cCAPyw82YAM78O658oOLsJJvpImWQe
	EuuRy9AijqpNT392Omi3P08HfT6afcJoq+az96XxbYRohap/LqUQehx5GMZS3n+TxcztjioBUgH
	acsSjcKDIDKtDp/1CblPrchHp70c3vLe/bVvaASdRWNhTbdK8yYg=
X-Received: by 2002:a05:7300:f602:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a577d5c04mr4079567eec.26.1797447042557;
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:42 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/6] HID: hid-lenovo-go-s: Keep cfg_setup re-queueable across suspend
Date: Wed, 16 Dec 2026 10:50:33 -0800
Message-ID: <20261216185036.4054918-4-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
References: <20261216185036.4054918-1-derekjohn.clark@gmail.com>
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

Fixes: e69b64d3d75eb10177f75d3d4947e032cb46eeb9 ("HID: hid-lenovo-go-s: Add suspend function and gate access under bool.")
Fixes: 8f456881ba40a04494440663231ba773a06588f3 ("HID: hid-lenovo-go-s: Move attribute init to after device query")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index 612f994d9ecd..fae871031896 100644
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

