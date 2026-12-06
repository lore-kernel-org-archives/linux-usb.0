Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525120;
	b=oBNSkehgF3clnQ7yYJdyUzUH4RGY05P47AF6/cThLbW8KLA6Bzkw+LHn3lg+Ay9lF+WB
	 VyObssfivO1GoH9fSFyHMG5NhrrrCVxb8k7kID8opgSCCv6kwzWpP0O4eSybIkFwYOIte
	 R6jcTBiC7NnkisLII8kNyAZoghWDrK7Hyjw5EDG+pDGBfS57dfLedshp4wvqpONp2BZre
	 MokDc6dvcBleFIyxBtSXROt+MIez7rHapJHUuIiOoIxzw5IahR8ODftOZNiUZaUDrz+1x
	 2TO/MROFGwTJ/LpTRkUDf7BYwBnKn9arqtFwrxlnaB7QFhbpEdwBnsIgtlo26pwW1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
	b=hAThCgNmveX33WNAjCxKj3dnElGpsZ2MicPPLs6d0GSdNz+iPsPCcxivlqVNf+2Ey/Jl
	 uumUnkqlavMBH4ZSKC0Ff8Yocz7uDgduhes62Vyl3xjzp82VSFcL6ZejtMiMuR2M3lcIK
	 +ev/jgWEwiZHlKelwBncN5WW+QhCzla/wgrYGB9VupfZhIYVwBpNGB59SmbRnUtWk5H/W
	 6oGcIeFbMmTmxlsdnPV83UJ2e4UZbOpulFslPdV4W3Wyx+Jbty964xgYFKo0JLojbOEtu
	 d99bLPOlBNtSozLDQq++sdrAtl6JUFUbrJwItSQ/UHuFGKAzizBYtZDdg3TXZfI0G6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiOiONVg;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ADE560A3809
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 02:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ADE560A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiOiONVg
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so5507995eec.1
        for <linux-usb@vger.kernel.org>; Sat, 05 Dec 2026 18:45:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525119; x=1797129919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
        b=EiOiONVgje+k15re+Ea9UGGDOF1JBJWo1NHxnhnjof6JZYelNiV0lbvpkChQXVpPRr
         31bezfW0/3KTjNLeNX4nGICJh3KnlWHTXQo/aimloP5dDmen0B99tYPWE1ZC2glV76D6
         AGX/YM8I/PHDZCZz7Y2MHgh47+rlrwr5QR2v7jYGZTugkoYH4hk5mYQci56J+RmFhOPk
         DRKLv7k3wbJoBl8XmRWhgJfwwlLkkQBNIQsrihn8gIzwmeiTp8fA0uFDk/GhQEtuJJKj
         vURewAMkU4OqLNSMAgc+akPZPymLmaDF77/r9ki8ZRzIrzMcTOLMhS/cocOLdVO+VjVA
         5p0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525119; x=1797129919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tp9g9ON4WqP4G+xowbJqJFNcKJrYbEiHeHgTbplJfIY=;
        b=KTlDVmxlK5yG9oTW2C2MRLMiIMxLWY4XdXUOxueRM8l9GYT6tL/ghXb2YGHqcZubP2
         O3sjb2rdO2HU9jQH5TekxYpKoaP7c0DWcRmwz/5Ib7mU9s2eImS97Puv7SoVe56YwAbp
         gyNnJSK+5QxRmvVi9isHVeLPJQxLVzJza6lVQQVpml9QLAsFC9ZBcMbmRx+eNRhCoKz7
         mGEBePXqVaWRNcLSW3d5QppLpJOVA5S39p3cSIylOfIyDdBQ07UTJvvR5zbCDRZBiyX4
         h+WRpCkBWENA1HBbnEz0EtMYCak1NFEgbkpSdrbYoMBmaE+Upt4fylor7SgWJCOKEjCe
         xIQg==
X-Gm-Message-State: AB4q+uEMjKkEisZEq86heCgBfgG1SqP2kNcqWpOorsiuUI6A6Sgzn8ol
	hVDt8U3QOOvIsacXfn4vcFnu92hQrvqzUGmwuzdGZ2XrDIUKy92ynyPOz0CSog==
X-Gm-Gg: AZFdTZfXaLdmd0NM5bb1nWzzUkd2pvGq7xp0Yt/epkdKEElyblYRBXxwkiePVDkHIyG
	XByDxw1qYcBrKneJEmXeDQHNBx3Jmn5QzyYQ2k8ffin5yyQL8rYtUzmVQACPk1VxATas+G26MWs
	HzqDT1Sn04pRzRduPKR5PsNfXxflJK8lb6Pbsuf3r/eZS7Jy9c2nHFnf22wwKLc0J0nZvxfL9iX
	kItd6ZurWiPkhFMEZDYqdkPCkqH/5f7UG8StLgUiCE7migjAnAGOhrcjenSQMVv3NjAaCV+6wED
	8rrdeIsy1LtG4/bNL1jynfFy1j29nXipmN1c7xT/uVICvwEH8UtuB77aLP/JJfAbHMWJZXIHPrp
	ZntyTGaZHnGFGOR4b2DJ4Y3ez4hMO3cwvJq//lDUcDowJl7sr2exYLOilT6DK4eTylQkAQUE59U
	SJNx0yFRVY84wUCJpf+q3gxk7DGbLG3M8oyTWVkh1oSZWp2+ZTju7DGPbTfnwgvJRHP3cUjD1Lh
	Erk5KUPcD0aS5v20SF7T1qvuf+XtZDxP1ZvWeE29KVR8E9dECzOfUc8rmFtHKGS/OBdS1M53vDn
	eWBiFCOCiLgguzHNrJ/bSD1nj4XpZ07YKf/w3fxFcRgRTT2m2iVwOJj1v0N/rJ21sI+J0yYzsMn
	rkPQ8Mn0w+XFx1J/yoc83yqjnRk/LNkqOZq5bFz/soeVSv8vlv3kLjeQPdz18mZErF4FZzS7Dan
	cXOQ==
X-Received: by 2002:a05:7301:6195:20b0:387:40ef:7b4 with SMTP id 5a478bee46e88-3875221241dmr7460435eec.38.1796525119298;
        Sat, 05 Dec 2026 18:45:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm25637026eec.8.2026.12.05.18.45.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:45:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Bastien Nocera <hadess@hadess.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/12] usb: apple-mfi-fastcharge: Configure runtime PM autosuspend
Date: Sat,  5 Dec 2026 18:44:53 -0800
Message-ID: <92dbc6290a8c587e9078da7da146f66044d7d14d.1796524906.git.rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796524906.git.rosenp@gmail.com>
References: <cover.1796524906.git.rosenp@gmail.com>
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

The USB core disables autosuspend for all USB devices by default.
The driver called pm_runtime_put_autosuspend() without ever enabling
autosuspend, making those calls ineffective.

Add supports_autosuspend to the driver struct so the USB core does
not force-resume the device on probe, and call
usb_enable_autosuspend() after probe succeeds to allow the device
to autosuspend when idle.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/usb/misc/apple-mfi-fastcharge.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/misc/apple-mfi-fastcharge.c b/drivers/usb/misc/apple-mfi-fastcharge.c
index fb4b975a62e9..83009b601da1 100644
--- a/drivers/usb/misc/apple-mfi-fastcharge.c
+++ b/drivers/usb/misc/apple-mfi-fastcharge.c
@@ -212,6 +212,7 @@ static int mfi_fc_probe(struct usb_device *udev)
 		return PTR_ERR(battery);
 
 	dev_set_drvdata(&udev->dev, mfi);
+	usb_enable_autosuspend(udev);
 
 	return 0;
 }
@@ -241,6 +242,7 @@ static struct usb_device_driver mfi_fc_driver = {
 	.id_table =	mfi_fc_id_table,
 	.match =	mfi_fc_match,
 	.generic_subclass = 1,
+	.supports_autosuspend = 1,
 };
 
 static int __init mfi_fc_driver_init(void)
-- 
2.56.1

