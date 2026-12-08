Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771872;
	b=e9CdDQrUDJfRCs2Ri4QlI2IfA5SjgURE0az7d/GXesN4WK/qBHkW+t3iTesPXp/v92v1
	 GnaYuvJd9seMKhh5tkzv1B9hP34TdcbtjMmfC3t7ijzZUTPbBwr4pudpGHdZPDBAULdVG
	 1Akj+hs9RsS3QtWPoP6tOTebiXeM3CMRWaaFM86ctoWEdO3HcszK/ziEnX+bJxLWYG6GG
	 KPx/GznFUvxokUMRWsDxEODiCGSeAutB8KMoh3DvjML7Y2ys5fpOdu0QAUhaAEdXGxm7l
	 jljil2Xn0NhTwy4eDLsodqXF+tI7/ICQFwrW1O55nnzcgrEpLgyJf4tlyNdBH3IYl6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
	b=qT0ua0RKWNrWQizE87LVhh30DacxQaG3vBsVynjsfeMp1aBHJ8FagA3GzYWNmt6aemSR
	 F5bkw2zywkziQVd7aAi5OIJYMI/Qkz1tjwaobgbJgKNtmSO0WKYd47FW+Boj3PWZBuvRy
	 BpVovhqLZtPHtXPiDqkyAGKPc9btnietbtqlNWjuu59X1gCe5uYgl+HA4aO/W1rHv4mNc
	 ZT1Vv36uHYSmvu4oL0h5NjnD8Cmua2IF7K6pWoxULMc3yOF2gorSInXKFm3smyU15iiP9
	 QTgbHsunDqHdsx3slHdxee+CISobqC1NbWmKe1S91vUri+BVyDuuhjIzEo5a5U4BOCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OhT+HQFg;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D20F606A33E
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D20F606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OhT+HQFg
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so593814eec.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771869; x=1797376669; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=OhT+HQFgqkkQ2eQfAQtp01eWpNj9gauRq+MOO4qknTIgR66EtFdYpB+I9TQ3rxUqJK
         MEYhJY9RO1GChI/h4/RKcslDdD5PKlA8ZWpDXJ/POs9cwTUNarYeAbqZlX7OEdazUVS3
         p7KXEZGOe3QX3YRjiKp3NRatUo20Rh6ICLv1ceGAxXdDzFBrqvAZwi1xQKBNMOV1utKm
         SEe/yFwi/X7NkGZU5Y8vrscVURFEDl/Cgvffh0ZqU/ORo0W7387d9o0qUsRv+IMUs5Yf
         P/8ZeMSQhEQemyEghSlHuLl8OpZZ4vXp6giUV82f9Qlme0iVDeJXOOhjpChKFoeFXrN5
         YDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771869; x=1797376669;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=gE1kTWSKLNB/RE8cYlYHuUrtXDebSYvBUzQ/4DCpz1krzSNmB4kPxO53zAOqgEenVZ
         UBq64AUmnp8vP56LdykQVcL0dsn/mvLwbw59sgNJ0GR/MflDPyoR/jAWvd3VF23z8Pw1
         dXs/HdaRvPI0RFfmkfvf5C5fWCmsoEMmG8xKrUdPeacM6YpnrUqmMKi/XG3kBO/PSnM5
         dnKRSANhRee7967eFT1ME84wEST1T8T8TLpqQ3KTrnY4fUXyUfCB3aIqYpXpbRJmR12T
         tedXRctbFFoVlmVn8GQ3lmgrmlvrpA15wuyQvyb/ha1uBmuvd5jQaVKYChmINXCQbqoz
         /viQ==
X-Forwarded-Encrypted: i=1; AL+hErHx+K1em3o6qH8jvd6Ipuqk1YUnhCBurkkH5as9SlRH5JCQo1koNmIJ6h1GT8Y1Ufcq4gNghblGtJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2vtyrDjqIqFzl5Giz3Er34In9Tjj9imgt92TLVJoEGtNf6Ko/
	tf6DkcJoRGIcKU9QxliGVdiZBc7C/cdTKdbm3VbIMMpDJ43ohV8KQfYt2GLPcmIuf3Ryb90DxbW
	PNg==
X-Received: from dyboy14.prod.google.com ([2002:a05:7300:ed0e:b0:386:b9bf:ecab])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69c5:b0:386:d2a2:135b
 with SMTP id 5a478bee46e88-389bc40ca7fmr857989eec.39.1796771868873; Tue, 08
 Dec 2026 15:17:48 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:40 +0000
In-Reply-To: <20261208231741.1857255-1-elkin@google.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208231741.1857255-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: chipidea: udc: clean up bounce buffer and DMA
 mapping on enqueue error
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In _hardware_enqueue(), sglist_do_bounce() allocates a bounce buffer and
scatterlist table in hwreq->sgt and swaps hwreq->req.sg and
hwreq->req.num_sgs to point at the bounce table. If
usb_gadget_map_request_by_dev(), prepare_td_for_sg() /
prepare_td_for_non_sg(), or hw_ep_prime() subsequently fails,
_hardware_enqueue() returned without unwinding the bounce table, DMA
mapping, or allocated TD nodes. Because failed requests are never added
to hwep->qh.queue, _hardware_dequeue() and _ep_nuke() never clean them
up, leaking the bounce buffer and leaving hwreq->req.sg corrupted.

Unwind allocated TD nodes, the DMA mapping, and the bounce table via
sglist_do_debounce(hwreq, false) on error, and return 0 directly at the
done label. No endpoint flush is needed when hw_ep_prime() fails: it
only returns -EAGAIN on a control RX endpoint when ENDPTSETUPSTAT is
set, and _ep_queue() already nukes any prior control request beforehand.

Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 98658b65b936..91caaf83eea7 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -705,7 +705,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	ret = usb_gadget_map_request_by_dev(ci->dev->parent,
 					    &hwreq->req, hwep->dir);
 	if (ret)
-		return ret;
+		goto err_debounce;
 
 	if (hwreq->sgt.sgl) {
 		/* We've mapped a bigger buffer, now recover the actual size */
@@ -719,7 +719,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 		ret = prepare_td_for_non_sg(hwep, hwreq);
 
 	if (ret)
-		return ret;
+		goto err_unmap;
 
 	lastnode = list_entry(hwreq->tds.prev,
 		struct td_node, td);
@@ -790,7 +790,23 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 
 	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
 			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
+	if (ret)
+		goto err_unmap;
 done:
+	return 0;
+
+err_unmap:
+	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
+		list_del_init(&firstnode->td);
+		firstnode->ptr = NULL;
+		kfree(firstnode);
+	}
+	usb_gadget_unmap_request_by_dev(ci->dev->parent,
+					&hwreq->req, hwep->dir);
+err_debounce:
+	if (hwreq->sgt.sgl)
+		sglist_do_debounce(hwreq, false);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

