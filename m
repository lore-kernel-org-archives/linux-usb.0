Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447041;
	b=iSELr7qqLBMmFsmWVLlHYDHoSs1vhoPkIU3k1SP8a3chdBvx/BiTAqQ7B2DlxB0atOcV
	 VkwcHte6d17Y/kncJ0DKYe855nZDA/fpmDoL7KuPuquY0EwMyy0uzAfW0L6S9NxGA4lkq
	 PDLjyYBU5t4YbHa/3kge2ioYMgoMbyR8b/Ccy3zJIE+1VyuHo/NgQ8iJdOGoHquzrMZ6q
	 P6p2FZ/YJ7Bv0Ok9LSLw5qNMHxP3RR8v26xp9WKo0g0h9SwEcAqVp8pT5pjAhXnI5rAIJ
	 V67i5TOe93CbFqT5OV0/9PeYm9+zC3vjmvR+jpsqYIbJf6P2t9/U01zjOZUvkcesxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
	b=cL0QTkJ1lYEzdtyUSUbPQ8zoe2Z3PL33RmK8Bi97OUHCz2Vq5GBvsWZxFjRDqv9Np3Q+
	 ZBA5UARW+EuiQyL3XAqkorGg61yp0aE2S8hocqEHoqklAphqah7DK8IIrr2pqClXbe8XC
	 QKhL6yKg4x9/+K7AnPVbdF6WJbgZLD1Or92bx2zod3XhS6Y6Z9BrRUFvAAEYBBsMvMLY0
	 /Km+SOIUMdyzg5Mi6M7naoaW7j3oyHt1lN9XGV74QEcLpH0vkMk8QcXBhE7koHYfNoLmf
	 nW8DyB0AlYCqf4Or3jFm5XmaTdIKrPU7P+CGiyOif9BV/XC5BZwkbiXn0xne4CFdYGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C013606A324
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 18:50:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C013606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JK9E64vh
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3017335c88.1
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 10:50:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447040; x=1798051840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=JK9E64vhjPePA8CSVXzxCBm+L+KhZ7DjpsoViYj3xmkT3AauqPQ6S71zjtiiceNILX
         QZaRfMBmsjfzCjQS57O+JUMQjxi6ZdSfWtVmODyyV4RopVY1IUxzyxh/jEr9ZcXJj6Vu
         +JWKP/8JmioIoeIDJREOKSd33QVnJZclMZV+w7NSWh2nlpGcW2wVh0h0D5q3DlvO4gu6
         zaQKyykDHrpCN/Hxtk3ztGT8NXmRuJksxzSba4bTBz545B3NUXDNzOZ0rVGj9Y0WdRR7
         msoccNZLZ/Tat9w0JeN80xWkNOF5xqL1BAD20RZbM3cKPU10IhP0LPfIR1Xh9ga99NQ+
         lEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447040; x=1798051840;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nbs5Ove7Mji0D6AOak0iuR909k20165RKUHyL2zXmUI=;
        b=hkfvk8m82geNMc6i5pfOBlwUtW+VPFLSzJ9RB+CvkJoOa8gsvlbjCVd9Ke1Ed3b8MT
         kPz7CKgmY8P9vithewWciroXTCGDGqRjgJgwfUIgQZQjV4ypbzrEPGaiGme1KZhEt2yd
         X4JiJ8YvWD39UlMYFYcj3HMAzeFZSxgNBYtMja7hHaaOBLbHpU8ph8SbBUU+1Flr5TSk
         9Hb0VjvsKB40+cQmpAjL3yjp+f/yIw3ouWc6QAo+9Z1enMa61k+AIsHxEapWg3D9/x8v
         Q1NelbzeLf1XIPnmSVt/knYbVlwb2jdMT3ZC1DfweJAMXe3asz+ifpCiGX1TBCowpw7f
         DR0A==
X-Forwarded-Encrypted: i=1; AL+hErGBFcpVQzLXelHF/0aDQvCDWuAFUSC/fJVqgyc0J34UM2hRoy742CmmjnkaBioAXDndbMoS+bkAbag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGarg01Y0gVDc05LkexdHKMs8A4xpoff+TZ1rchurqFvsksYmAe
	ERRtUziGkO1B8KzcFglzyzWesy6iagYNRG7FO62u1a1RJ7dY2rfnqjJx
X-Gm-Gg: AZFdTZcbQrSArc2xidfviCnoSQPcgslqM1QYwqdsQpcgTyY7SnTCwOEiMUaM71jQyTH
	5os7NZHE/S/rwdqNNCXmKvP4US4JfghOySeIDDbtnyFVZVjFORqVl+pyCfWulnWgdMXSRe8szYo
	0RAC5RI/qfnmCL5dKjn9UVG26gvFlAonijQyJY8WXwf2JONAS5EXqzMV8ywcsFNqLXhP7dfpbjL
	FGHahWxE/T+IwI+zpQOE8xWqaGfhsRssVutGvPSdhoXqlfowq6HyX0QcCSds/3jYW34gB+Uqp57
	fGXzTHPsJVGB4iIADEqcq/9Y4JJU8gI7Dx2QHdVQVNqaQBd6S2uc9CFypxqdP3lAm21mBVl3oL+
	GEIQtPxwmRABfwOG32U/wmGM/maeoDcbEWXSRQFuLx+0fGf+k0GQ1ultHvvXhdPpp5HiNRoU2d2
	FvQGHmlywWMNX2VPGIkmnGVo+8gVGH6x41zS6R/tjLGCIvpb6khhgAgD9G3oPahAnyQYkeV5v1a
	7ar+lsDtE6+GJ8widmG8EPPO0GW1/18GfOfjC6f5MJ6j1ju3NWr/8FGE7SotKgsbeQE5SdD1eTX
	VSIfsEsTvDXg0FxXu8Bd5c7W8u65OD63y9AuLYL6xQQedsX1lkSjUwmU+aoRK3U6bkAcPAliC5d
	nIErwv3TevfRmpV22Ex8+7JwaBKGL65q+OykIJvivq+YqShD13eeX
X-Received: by 2002:a05:693c:2d8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a574518acmr3809195eec.2.1797447040408;
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm8686567eec.19.2026.12.16.10.50.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:50:40 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v3 1/6] HID: hid-lenovo-go-s: Stop and close device on probe failure
Date: Wed, 16 Dec 2026 10:50:31 -0800
Message-ID: <20261216185036.4054918-2-derekjohn.clark@gmail.com>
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

