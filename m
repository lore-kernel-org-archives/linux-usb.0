Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521365;
	b=1PYU9QGn2kw8Aa+4SAeLKaL4pzEepFRtaHr5oEqveqGv1shOGJadliFyb1IyMujoKnsd
	 thfNddWEkSUfsGd5WQg2SKD4TQ0O3QIG2x9is+tiYDXtPFPZJFRxzcD5XqKMugXg08T2Y
	 WLBrRpQTzyZhyL+Ed4mdSIQDb6JUtMvrPWrskmVoeos9jmbKHifOqPUTOfQyKKDcBqjsU
	 Umm704FKgX8kE3fNOyJ4yQX4L0PN5baGjLXfE0jfdRGTZmWWY6+b807Bkr2MKTSHwi1/m
	 mylxmQXwVK0U9QrVqbcT4p45cOGhIAfPd/3U1TupDETGjcT2fXczUww42LWm4SUvhHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521365;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=3mHSlXXKjcD2OYzehdAFszlZ2gNfkZuy3C0l66SLdhU=;
	b=M39Jqtp2woGMiU1agHsHITyynJrRJqeVp5zqoTPbzEC7WTv84S8zzgqQiWHlXCZ80PNW
	 n2DliATWmXj4nxENgExVDlxCq1P1ACwh2myjKvRv1zK/EAJfi6JbCULOpTXu8EyPVX+xh
	 rvO6bucWino2ibceSQO9dGkol0Hp4LYJ0lhyEx85XeaYCgnvddyTloEPdUcqeExhJGSBg
	 VFhsVWxJFU5k0gyFVKF6hpcGymYMbOSRKt9j7fS+t5fNGTErkzOQzFOMzBXw7YsE2zSgI
	 EDgead1315ktc70WKnG7yX50kypNbGlewMB+jRKwTYWCP8h7qCs/iKXE4Y9XvHiST/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HqG4vvfy;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92A91606A33D;
	Sun,  6 Dec 2026 01:42:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92A91606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=HqG4vvfy
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fdb37d8d;
	Sun, 6 Dec 2026 09:42:42 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: pawell@cadence.com
Cc: gregkh@linuxfoundation.org,
	peter.chen@nxp.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: cdnsp: Fix potential ring leak on stream allocation failure
Date: Sun,  6 Dec 2026 09:42:41 +0800
Message-Id: <20261206014241.3413283-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa24904828d03a2kunm45bdc1a898acb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTkgaVk5KSEkfS01PSxpPTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=HqG4vvfyuppfHsql6A8dnsUSdtEgP7WEGSnToYRuJ/ew4/c7IWKohWgYXOjKmF239KRHU99cQ+ZFVU7Nm/NJVIBaO99uXS6rJvMBvF+iYl7GvdZQAk0vE3P3Nr6OIMNZGCbzmeEWtPEuQs3CT8TEf3u6/dkJQCDctAH99z28wQE=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=3mHSlXXKjcD2OYzehdAFszlZ2gNfkZuy3C0l66SLdhU=;
	h=date:mime-version:subject:message-id:from;

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

Endpoint initialization allocates the ring before its streams. If stream
allocation fails, the endpoint remains disabled and its ring is not freed.

Free the ring and clear the endpoint context before returning the error.

This issue was found by our static analysis tool under development.

Fixes: 3d82904559f4 ("usb: cdnsp: cdns3 Add main part of Cadence USBSSP DRD Driver")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/usb/cdns3/cdnsp-mem.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdnsp-mem.c b/drivers/usb/cdns3/cdnsp-mem.c
index 419309c..f2a18d2 100644
--- a/drivers/usb/cdns3/cdnsp-mem.c
+++ b/drivers/usb/cdns3/cdnsp-mem.c
@@ -1006,8 +1006,12 @@ int cdnsp_endpoint_init(struct cdnsp_device *pdev,
 	if (usb_endpoint_xfer_bulk(pep->endpoint.desc) &&
 	    pdev->gadget.speed > USB_SPEED_HIGH) {
 		ret = cdnsp_alloc_streams(pdev, pep);
-		if (ret < 0)
+		if (ret < 0) {
+			cdnsp_ring_free(pdev, pep->ring);
+			pep->ring = NULL;
+			cdnsp_endpoint_zero(pdev, pep);
 			return ret;
+		}
 	}
 
 	return 0;

base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
-- 
2.53.0

