Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133644;
	b=zat57GH7tgMAfeYKYfaF1BBJIKjMIOKNBQMFeizdYaCqA21CGJdzta8wqFrdlTqtJLyI
	 bzGTbs8bOjoSBBYoGwpf3/EKaLExvWfjriaLvx6NfW7hr70LgHXSTGbdvrGPK/WrXMdHc
	 b22goKNUDM9MnXnXXd4BlheDPA4DNZyzkvZ3JAyDdsdIoY1mKgch8Eurxg7Af8B2ZjCTe
	 M/bKTESvESuY2jttP4Fjd/LHVW0B90TAkleZUtcrITKFBocosvq3j4FrwC10jBS77yucQ
	 jQ/9FkbonLv/8ST4m/uqK5d4pwhyndzyIoUFff+I8LAOK1d07vnr0amCf2lILgKFVIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133644;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5hpNb806O7w4ZiyAiFal9EO0zUdh/YZZc2Mq7+frRmw=;
	b=q4wgJ+oTAagfC/ovgcF/i+TL5SvOo/Q7/fC39mg87gjoaLdGa6m2QFQTCC1ivSxm/5dn
	 BGsbDEE3hcaH2BAthzcms+BbbE9WNry1vhGeyWgYZMDMkRaJheUbZ2f0fF0SQ5gtlKoeQ
	 zX7XqPIxzfp4UYx40piy4Td8i+HjitsmkGzyMSw+O+z3oqOVBstFDQ8pOpHwepGSD3jU8
	 bkc94YmFeiMJTXdr6hEU/UIs3tsep1SXNqweCucUXJfzifErAabo0mzP/+qRGteGMnwMk
	 aoo9jRSFsmOr63XeEv5qRJNmntb5cmMV9yi8mi2h3z3Dhkg9wX0OgVacFiyRr6BkLoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vF20S3/x";
	arc=none smtp.remote-ip=91.218.175.195
Received: from out-195.mta0.migadu.com (out-195.mta0.migadu.com [91.218.175.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE95606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 17:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECE95606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vF20S3/x
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=rfvrJVvVTB6T57QjYHvj4xseqf09a2ntG01YCIwViYI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133642; v=1; x=1798738442;
 b=vF20S3/xVV9JvGMt4YkpYx2xFZqBqKgCWtrjjcRinWw2bwozrtEztQla1hf46uyOThIHfYXX
 C+aLBY/KngOwi0DK+lO23swbXajXFcMisdmOYyq1xTRM5TlEiSlzoiAZUuBUErgsPzWpkINTOBy
 n0XwMcwW79/jk2ctxQzQfcAc=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d524125699ef9f96;
	Thu, 24 Dec 2026 17:34:02 +0000
X-Mizu-Trace-ID: d524125699ef9f96
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] USB: quirks: Reset SanDisk U3 Cruzer on resume
Date: Fri, 25 Dec 2026 01:33:28 +0800
Message-ID: <20261224173342.14067-2-cheng-yang.chou@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
References: <20261224173342.14067-1-cheng-yang.chou@linux.dev>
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

A SanDisk U3 Cruzer Micro (0781:5406) stops answering bulk transfers
after a system resume, and the first READ times out after 30 seconds.
Today the resume fails before that, because usb_get_status() rejects
the 1-byte Device Status reply of the stick.

A reset gets the stick working again, so reset it on resume.

Cc: stable@vger.kernel.org
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 90a79126874c..354162298592 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -400,6 +400,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	/* Midiman M-Audio Keystation 88es */
 	{ USB_DEVICE(0x0763, 0x0192), .driver_info = USB_QUIRK_RESET_RESUME },
 
+	/* SanDisk U3 Cruzer Micro */
+	{ USB_DEVICE(0x0781, 0x5406), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* SanDisk Ultra Fit and Ultra Flair */
 	{ USB_DEVICE(0x0781, 0x5583), .driver_info = USB_QUIRK_NO_LPM },
 	{ USB_DEVICE(0x0781, 0x5591), .driver_info = USB_QUIRK_NO_LPM },
-- 
2.56.1

