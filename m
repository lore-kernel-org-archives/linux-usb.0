Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796034898;
	b=fWMZoC97pVcDVSZxRiqmi4z1D2MIIVka8I8658s8Tu1oLKSf9hwZS12SdP7MiI8jXL9d
	 EBBHzLeAcdEllQztVMHy7yCYofbQKnrle1LVJs7fKDh5WTKizx1f70XazrQROwJ7Cewao
	 rXNKBSaZEWXwbS4DNaAGO0V/YuD2KnTvRTkY+oli9xos0Ma8l2p0Hl07f1qBY9mE17tMN
	 m6wWXJsrFQbWv5b+CgA8AD58lfEI7OvbUHwxHhhoDh4Go6WpA1wpsrX7Z8rIBNhSOMjps
	 MArnSRXM4ChMc5hC0mIIMgsXGaJhOcNl87kFjLtBLhh3pE+2RDwsv3pHy5dinE+nA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034898;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=UpvDxpMClY4PW6ZcIi7dGdACZG7Cyn2OQPDwJY4sBI8=;
	b=mdoa19s7RoFNvBubuCwsD9WpO27XBg/LUrU3Hsn1Hdfq+3qD1ivl/12B9Apd/NG1cs9O
	 v0/H65QpFIPvHOWb6Jb+yEtifApHLE7pDfFnbugWdcz/l+uRIc2WBl4Tr+JRalEdhZzHj
	 6XQqdGABr+TKSzkprFRD58dK488/xHqWgRcWwzvQzDpjnVMmxcpBc2/eR9FaWTblN02M1
	 q10D33OQDPymlZmqZP1mGxkZiZWQhqp7yN2M+7kOwV1+q8rGVsEPogieWSqL/r70hAEgB
	 O11lz9vTIvuLiZMDce2RKt6PVPUF91hKqxtc+pxsFBl8j54y+K/opLzHyliw5PPB+ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ph9YHJ+k;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF741606A32D;
	Mon, 30 Nov 2026 10:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF741606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ph9YHJ+k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Up
	vDxpMClY4PW6ZcIi7dGdACZG7Cyn2OQPDwJY4sBI8=; b=Ph9YHJ+kcoF9yVWeAk
	EZd4UFNoxSJP4ie+y5yoW5xaDkf/GtNu0w2msjRQX/oaftTTGtFvueCy3sDPG9Dg
	B7duThoqekQQ0znsbY1AC1KIUC2gCVJ8FPbDnoXjN8JAP4h2l7TDMNPJH9/haZCW
	HQqlS3hnUC/wjVjtojg2xEPRg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3l4A_UQ1rMHsJLg--.4739S2;
	Mon, 30 Nov 2026 18:34:39 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: m66592-udc: recheck ep->queue after reacquiring lock
Date: Mon, 30 Nov 2026 18:34:37 +0800
Message-ID: <20261130103438.1384118-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3l4A_UQ1rMHsJLg--.4739S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CrW5Zr1fCFW5Jr4DtF48tFb_yoW8GF15pa
	1UGrWUAr48Jr9FvFy8Grn8Zay5ZrZ5KrWDCryft3WakF1aqwsYvrWUt34YgFyfAFykAr42
	grs8KrZakrZ7C3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTpB-UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QCC0msNUUCN6wAA3s

In transfer_complete(), restart is computed from !list_empty(&ep->queue)
before dropping ep->m66592->lock for usb_gadget_giveback_request(). While
unlocked, the completion callback or a concurrent m66592_dequeue() can
empty ep->queue while ep->ep.desc remains set, causing list_entry() to
pass a bogus pointer to start_packet() once the lock is reacquired.

Recheck !list_empty(&ep->queue) after reacquiring ep->m66592->lock.

Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
(null-ptr-deref Oops in start_packet() before the fix; 0 findings after).

Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/usb/gadget/udc/m66592-udc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/m66592-udc.c b/drivers/usb/gadget/udc/m66592-udc.c
index d77c11c4e..97cca8442 100644
--- a/drivers/usb/gadget/udc/m66592-udc.c
+++ b/drivers/usb/gadget/udc/m66592-udc.c
@@ -729,7 +729,7 @@ __acquires(m66592->lock)
 	usb_gadget_giveback_request(&ep->ep, &req->req);
 	spin_lock(&ep->m66592->lock);
 
-	if (restart) {
+	if (restart && !list_empty(&ep->queue)) {
 		req = list_entry(ep->queue.next, struct m66592_request, queue);
 		if (ep->ep.desc)
 			start_packet(ep, req);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

