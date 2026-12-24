Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798133649;
	b=reU24lPv/wQYjePQ4J2dwTO6DZ/01Dq5HyoylPshuF8dHkO9GN4XRiKyWL+ZXxIniS0X
	 20+/mAPd2U0F66d2G7Gd2Nv3IL438yTvB/G7uXREp11mLDw8Io+/wthWf8UzOFQmjNiuh
	 5QHgHD1vNPvpLU6yAM4ikDRniidRFr7QJNkBvD1nPiZDHCC9vzArhkMwxWTjjsx7UTm37
	 LIUEWfUh8XzBwg2kVsEwiUTzHRWm1Dfsnhci0TWKEnjN6nvuftHGvfZ57Fampvq2EQovV
	 CovB2FdgsxoRgamQtZoWJSCeStut3/ww2yGHP1r5BBu7wM91pfVBcZYsKiwy/rrj06g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798133649;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=evO9BUVVJBQs1a4fULeOjL/vOFGlgUbxucsC01lum+M=;
	b=wBy8MMBatFMc65d9+KbPmXHy7vb0O81QLtNWQNSCYj3SUxY/68k8IRdYl0pDLD97SG80
	 g5mFMlmwkB4xEQ8PQWhga75D2UgalSt9RIIItWUGWqzVEMofUMVEJZKu7TDaK2evniit7
	 Yo+XAVvAQ/f3MUs8++zJ274IRcfcUY2owSvuQVuKkLMSCI4AO5MMoUEkhDu298V8K0BjK
	 7BDNfwZdcxcVcioI5U9J39AhHo8yOzDxN0pzJyYt0FWW0i0iSVgUVyXI6AQ5YNOdrxFNK
	 gBFIifYZ8piNdlqs97k1gF+qJEzqaVxpdB67V20LauJHOigvPsNgKSf3nl0C3jHxLaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHNXJPsI;
	arc=none smtp.remote-ip=91.218.175.197
Received: from out-197.mta0.migadu.com (out-197.mta0.migadu.com [91.218.175.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85F2606A31A
	for <linux-usb@vger.kernel.org>; Thu, 24 Dec 2026 17:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E85F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cHNXJPsI
X-Envelope-To: linux-usb@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yUJeEVNqVp8zjV7iiFsNts7IJAQ2kLmmGI2pTrMqdPQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798133647; v=1; x=1798738447;
 b=cHNXJPsIxcj0Xwk9mlc6xcWnOwo7SoTQDFUQiSMcHOc0Dz3YH9Z5+puj28i8vzOZ0io8UaLP
 tCPBmjOEc+OflB5a4qVOGCnQQsNZ1rBTZJj1CAPzeabv2tDIT/lCzmBG+vixgt1bTQzX6wyMqUP
 W335SSRhZnWJmoN/UqpYMXA8=
X-Envelope-To: linux-usb@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b1d304a608ce87ba;
	Thu, 24 Dec 2026 17:34:06 +0000
X-Mizu-Trace-ID: b1d304a608ce87ba
X-Migadu-Flow: FLOW_OUT
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] USB: core: Accept 1-byte Device Status replies
Date: Fri, 25 Dec 2026 01:33:29 +0800
Message-ID: <20261224173342.14067-3-cheng-yang.chou@linux.dev>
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

A SanDisk U3 Cruzer Micro (0781:5406) answers a Get-Device-Status
request with 1 byte instead of 2. usb_get_status() returns -EIO for
that, so the stick is disconnected when it resumes.

Commit 46dede4690bb ("USB: accept 1-byte Device Status replies, fixing
some b0rken devices") allowed such replies, but that was lost in
commit 15b7336e02d9 ("USB: simplify the interface of usb_get_status()").
Accept them again, as the missing byte is reserved and always 0.

Fixes: 15b7336e02d9 ("USB: simplify the interface of usb_get_status()")
Cc: stable@vger.kernel.org
Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
---
 drivers/usb/core/message.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
index a738d03c23ea..4fd25c55def9 100644
--- a/drivers/usb/core/message.c
+++ b/drivers/usb/core/message.c
@@ -1229,6 +1229,20 @@ int usb_get_status(struct usb_device *dev, int recip, int type, int target,
 		*(u16 *) data = le16_to_cpu(*(__le16 *) status);
 		ret = 0;
 		break;
+	case 1:
+		/*
+		 * Some broken devices send only the first byte of the Device
+		 * Status. The second byte is reserved and always 0.
+		 */
+		if (type != USB_STATUS_TYPE_STANDARD ||
+		    recip != USB_RECIP_DEVICE) {
+			ret = -EIO;
+			break;
+		}
+
+		*(u16 *) data = *(u8 *) status;
+		ret = 0;
+		break;
 	default:
 		ret = -EIO;
 	}
-- 
2.56.1

