Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377801;
	b=ANHTJ4Ji4jcdTgamjWeubW+wa3IOuVroBHoA21NfYclNqaV/5k7dMxqEesRQ4hOCHhtV
	 W1XHzYHQCbfVkAFmP5Pc0n12e9ig70kthd4QmYEV4urZLLDZHJUG3enxOBuYNrchhJY1C
	 vqmul7AHo7a3w9OEfd9jNXiJDKf+otH212st2jwliqyIOTRddyE43Edh/yOHDFDaPYGWF
	 VR3ktyP6pz2f5zPJWVPSquhlxn/J5W6tCVkZL9e6o9Rd4wTUAdH89yC8EbdD3w5L8dzFr
	 dGC32DJyLvCuem1d9WepRysCiwpa3Px/FIRw4ql2x0nto/SQjGpa76j6whX9NxHabmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=KabYFNbAK064VO5j3wRX3eEaUGHFT/d9QH5cojNriggkcFKDIOyRJq4/H7WpPjkda19p
	 lvfbQ4XnjwOLqu5l7UQLL3xXwT+1L74RagAI9ZhomRvGwOfBLYPNi3Z3H5frzYmLHWxVy
	 bcI1vFk54ygUUzo9gICuTg13XL4+OA/q5ob/bX+QKoKHyhTFXWALHNOXy5jKXdcG/9Xft
	 1RgK8qEeMBLvwM9Y2r+Ams5Zz34OqhU/o+/cBUbUbILdm+K4SQyEBHIzP73+3L8q1FTyM
	 DiAe+mGGqrElZE31nQ3vjfcR1xX6ZxLQq1CFUSfHpyWCtf9t4YKUogZI0yj/A4Of9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kgUL1sk/";
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D943C606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 23:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D943C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kgUL1sk/
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f9938cso1473454c88.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 15:36:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377800; x=1797982600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=kgUL1sk/Pb+wP+CLMHH6lAlgcla4KFdTvuUcCBnw2fg6ljalMP1Oq0cRNMLuG/fZXH
         VtRWK0qajIg3bUUwNadgBYLPj8XeLOGeJAFNSJQx2Yo4T75mTZBWA7S/8IOAMabWmdBD
         Op6CfCRGTD9Osrj3CeAu7NrthCXNU9XWieWCwBfO74KCgctxAlegne5hUl5foLbdlL5/
         XamU6uIJ++cvjt9DLFTwtXmcKTm/brOE97LKQK9qeoHzUCUs5+HIjdwNL+w2gCDp8BCm
         WoiZRGE5fCqKZXv62hVEHe8e+FFishMUwso+PcrTUeHeR6vVbVO3p/Dobks368du1Xb5
         At0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377800; x=1797982600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=aCNe+1KWk4fHirG4QsACjojAPxYGjB6AD4YCvRJ/8d1YPPnbLcmMe6ljUDhpjA2xTA
         iPLSOz8RSgJjz3vOeinP7zOsstkHb1iGIbH/9vaaK6tvk3MgULK4ffw3/6aRK3DAhsYf
         J9d/UlEHAUBJlSNRg43322K47K9yiqlvckY8NSQBDAbHKiM7ToCwS8MY6od5Qeoc7UsI
         znwsx+hVl0g6xr8qezI5Cymy+78xgnxdbz5c3PSF8mJc0yLKiLPR+uK1JQ/30moRjH3S
         /Eid7pC+o95xobr6bpe1HQqop2G/GIJbSfLBCpVaNrhKQ/yFVQ/Blp38QW12COPPp0/M
         u3DA==
X-Forwarded-Encrypted: i=1; AL+hErHPdRShePaRSmgjjQwO1mOw3D8m/AU+cGQxLAMzuHXkAuArKNLNFMVXGIxXTIOXatALJndSnzCASdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5Qf9FrBPbTrwiye2QNVQY445iEQTwQVOZMEJbL4byd9FCQLPr
	S6Bm8tjQqwcMBsz6scc8SzRyOFgitRPEVAUwdKYXAbrGkxWwhcShMt3T
X-Gm-Gg: AZFdTZdqwcP+rLhSzO49IpmtJTXiHY3sAbBi+f8tRh3UdKJT4UU9qcF0DtBRzvDuXrl
	D3AZsajH1H8DmySuJ2E/WFcbAlLeS93isrZ4njXNytcErnNRw8wdeoIl4ElL25L2J+G6nJH/3FA
	BupIjsUzukw1fHT2/Jb3czXYXQiteSBPxvCiEKAN7YOjZl6Rl8CG02SR7tdc6L3IihADjGSPS2u
	cDOSIW5j1QKkza7yLh12/kUtpLID0CDOJcd7aJ8SKCbznkJf7eZGGfBCXjU9ydDNozNZGnl8C+q
	RMbVQrEGH0sKkqJlhmextBteDAEWV7W2p45cjq7bWI82ZTO8U4DFGEkVJl8OxnH++ZC/XXNd4fE
	7JWT++0e92m3iS4ldJPKZ6oKst7ExFlla+STMfxH/rFynthpk6kuk5eSeMn3A5z2zB+8wVDZfOi
	fuLPqD9X5sf48qNAIxEnCLqJXbrGBSXugnYP9CFKYhC0i76Tupr4ni2hlXn+To7FZ8SZO4q8yXY
	kxOUYx5c/zU+WuyGQKCgWNwjzFksvZvu/hwXsWnQTZAMsfPl2Z/5BG4taFWw+eeSi01xNxDFMoA
	cet0ofH7zF8DDW7tVNCR2mMqbs1UdoJaQZCgjBoiqEf+BAKGgQ9GRDP3MkZZuN6wzZtO9Tujp39
	XxOm0PoxArQClZomDnaV0lisJAqcr2Q==
X-Received: by 2002:a05:7023:e56:10b0:1b6:2c3a:ad25 with SMTP id a92af1059eb24-1b858987fd4mr1039962c88.8.1797377799898;
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm7088865c88.11.2026.12.15.15.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:36:39 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Tue, 15 Dec 2026 15:36:29 -0800
Message-ID: <20261215233634.1433248-2-derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
References: <20261215233634.1433248-1-derekjohn.clark@gmail.com>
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

Fixes: a23f3497bf208c59ad ("HID: hid-lenovo-go-s: Add Lenovo Legion Go S Series HID Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>
---
 drivers/hid/hid-lenovo-go-s.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/hid/hid-lenovo-go-s.c b/drivers/hid/hid-lenovo-go-s.c
index c922ed6ef83f..e77c55fb22dd 100644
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

