Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792837;
	b=hSJSy8/jHwuKEx5TLybGnY4BovzBjR7PyFIIBXfbEVLvkcGUsNm7xaTz/YeD7fm4Zfc5
	 jGf7YbzcZ0nwB8/sSdgW6tETJnBT30tSyIc/cUlIPLFDCrSqeLYZ/T9/y2CiMYzdcxXA6
	 wZbQzNLWpiLnoP6N9AhiC4vm3ozF9B8imHInoAS4DCfrDamDEGlAX7BGyfyON3wJQLAd/
	 NPgd8XB0zPDoQ/na2VBJkKcTywp6oDgSIllxP8zEpj8MSZw8oM/Nwn6fM0wZ1IezzQBN7
	 SE0Y0GSLceGwyfI36WYLWmAZChqapDSl0ssIzFvESvFTR3xhN3k5YqOk4uZlcWXCGog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
	b=bgX2KAzgQtJKkMkM0bXe5As6iw0h12n1c+cMVloKOQrB5hkGxLSTHxOFoyxBz5wOwc7J
	 CzDdWycmi3JJNtEJ4XF3lZy9PLFWE2TqT2XTJl1aC4w7O9SKrTGMhPsCkK1KYQFt3j/NS
	 uMAayF4nxbZMLf2fgfX/tM+Hw8Qx2m9jm61arf9XhjTZzNUhKYmsziUe68pJRW5L0s5Rz
	 MiXAmFTKaaJ3RzXyAi03gDPFRH2cwMPn8jgOqG8mTruAQF2hVXP6FLLJYEEEKcISn4jMV
	 d2OBB//yc+5RZ8O695qbjIdkF9Ict9R+h6R0m+2wz/gl5+H2JQsXoyxKRLC/FYsAMDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF30606A68B
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 08:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BF30606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oHS+tofE
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso2199117eec.0
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 00:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792836; x=1799397636; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=oHS+tofEENuJL6Pfo+bQjn+V+wq5YnwkaNQZUX7uYgplTrPnyAth6sTtBGOdDwcZwa
         JCAnk5TZP3dAby5du8AHC1XUenKMx2wGjXdx355ZVEDCUBhE0wNeVQYcwynbVHquAe+A
         oSxPS/NOT5dxhNwN5wMGhLOulRP4kHarxl4W9jnEjjVMMDFJqKsGzP+xMQt5vLibLRBS
         SZ7lWlBFPUc3t1r6SGCiDH738bkKtPWaiuQwLv960bfTmpSm9vwNMV+CU25yQsQb2SwY
         gDMjOCL6tRnE1qW3BYDOO/1wax64aTV4EhFjCUkCj1HiaXN2HLq7UDYl52EtB7OuiyGs
         WsLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792836; x=1799397636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YgxA/VSjflsrh1dAE0w6rw3+BJYx03mUHmGsK/AQxC8=;
        b=h8lit9rvmqzsUHf5umIIowO0tGYhQE5qgzw53jX23gKzR0GTQ2N2Ssj1neOjnDjDFZ
         11fUkh5WxgN396PwVRSvPR9rMQbe3Mz+BddTYjD9petk+olOFzNDmKwc05d4FNtVhNaN
         BRGlc0IVW2om+omJKPoWsFK9cmdB+v1Oinqx8/JLNHEHkbroqmjNlASwL6Ja9eWmgldJ
         c5usz+UvsS97rYEVVtlmW3JiDha095tiUVyoQfFKH4iQuQYYV1rO5576C0//1l5vK4HB
         N+aagzAnXqHRqALYy7VBPXbGdDgi6nT39aQ+rlG5mEtF7hJHPWuWrovatJI+FpEqyYSG
         6qeQ==
X-Forwarded-Encrypted: i=1; AL+hErEnwhh+w6QoXeCykCRHgtRlpHOUN6L53Hecnc0HOLOhknYoPKEmxHGiUYKzatOQAuvVxvlDT28hjZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoeS1HbY5DEaLK9ZL/IJWifJTaicmQEA/c7bI2PMGgalniGOAA
	zaPAxHNvjsna5sSZFBa5buuFtw2osZxnZd3VwcxQCLlssmXvpdGaP8tz
X-Gm-Gg: AZFdTZcdr818kckPwgmuPtmRSx0tBwciSaa8CSF3xc1g8VAf1FEGWgcGr764tSDmkVX
	4E/DE+1bxaqG7lkj1nlHv3iTRdujJfTWQWsUGskeDUTCx364Kh+4B9eXcaEz1rBWgI1mD4orwOP
	J/AilooUMyJCpLzwxwkRIaffFoFrACCBelyp7K3IHyrjY2UfDp6RO5R6i+iSGscAW7cDlET6tEy
	WD3zzWwbZXMyiT434DE7v41STgAnNktr+5L1531KBBBJT+N/VJcSBCcgwJjgTGt/6z8TxLVSmVA
	QiBXRIUGUEG7d/OuW4SVuwQW/ck52Lylz3gwPNaYjdmz6eLA6+yz/cdzDummWDuaEiamIHRB+iB
	7WaDXv7BSKJCHU0dE5foTgCiXNSk5Q/inRyY5Eawea0xW1lrC0yEZlrFINXrqBU6LkKWH/GGjHD
	db1+/V+g0RZ6Xc8gpkPrYO8a5pVEEt1TRiHL7Xh/8T/hjLD75AXBJHsXqtncn7rhu0ap4fVdX65
	O+E7mMi/xyNtl3kZ6I66w/EZk2DsP/hZ+weQb4ju3a9TFd97pkL0aG+anwXWk4y+kBs4dkL7kc3
	QxxXLaTzC6PiRkD3ugBWOA3M+2de6E8dMFRksQ/70uB3jDzIwAfN6IaiGn2HY+3DhGuK79L/J0t
	NPTeINYkSv2gVtWjG53Pw32s7lvCOv3mGLTsHecUdWazd9mpFxlfqJdE=
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr60915126eec.22.1798792836388;
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm93538038eec.11.2027.01.01.00.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:40:36 -0800 (PST)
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
Subject: [PATCH v4 1/8] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Fri,  1 Jan 2027 00:40:25 -0800
Message-ID: <20270101084032.2345285-2-derekjohn.clark@gmail.com>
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

If hid_gos_cfg_probe() fails, the HID device has already been started
and opened. Probe failure does not trigger the driver's remove
function, so the device is left open and running.

Close and stop the device on this error path.

Fixes: a23f3497bf20 ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f7..e77c55fb22ddd 100644
--- a/drivers/hid/hid-lenovo-go-s.c
+++ b/drivers/hid/hid-lenovo-go-s.c
@@ -1749,11 +1749,16 @@ static int hid_gos_probe(struct hid_device *hdev,
 	}
 
 	ret = hid_gos_cfg_probe(hdev, id);
-	if (ret)
+	if (ret) {
 		dev_err_probe(&hdev->dev, ret, "Failed to start configuration interface");
+		hid_hw_close(hdev);
+		hid_hw_stop(hdev);
+		hid_set_drvdata(hdev, NULL);
+		return ret;
+	}
 
 	dev_dbg(&hdev->dev, "Started interface %x as Go S configuration interface\n", ep);
-	return ret;
+	return 0;
 }
 
 static void hid_gos_remove(struct hid_device *hdev)
-- 
2.56.1

