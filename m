Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771872;
	b=b7deKJdMWBgw4cdAd4TrQ4BfG9KH/4leteq9ccJaKBxiQKNFv/aOcUNBITQfIbFgge8F
	 DrIOSejAu1hNXyeq7jqk9K5CZi19oC/XWxcZqsStAv9B3M1+8Lxm8li6nweeFbXRfW9YR
	 X35B+TZwvj+9fSEgugWDCM5tGuF+7oK/1JnOxwk7l+6qEYlYjlq3PyBFLI1SSONeZSnd1
	 n+8cuzdJBgNFiYs4zaCvCi+rYzHnHCyi/3nCnEjQ3qyGS04TRfD+Mpb/+EN5nOC6EzcTi
	 KaVFCZsQU8RXvo2YyhKiKxyZmQ6Ujpi+NnBDlZJKKFvZPStsnemqPbFrkhFZpqxTxWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
	b=T8q7qd/dFTCifM5hn39Q5+OXvVt5NZLa7nYHqHAqU/kXQv11DDReDz4Mw//a6w4rV/Hp
	 PxtBwT+AX28cEMBBqspJz17bz73NiUg9Qe+Avkdai50FfEFHVnZz4KQFWeIIl9cohbpxo
	 c25jt7LFJqlyD6js/N/znYz6pZjraCvqMLDJ46Mq9UsMXJdxFTLSaqDKzg0JtSs6grpWI
	 5euonAU71JlN9QJX4NsBCIcKj79rYTjtIdqtehH+xG8NvwPhG7LdZe3EahtHVHhjBHcfK
	 eeh/bkuCi7BgxkgMLR7G0Ti1PfwAkPL0pZhQFcBRBiVp7ASZS9gakBOl4wdVvov6AOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wi3BuwYB;
	arc=none smtp.remote-ip=209.85.161.71
Received: from mail-oo1-f71.google.com (mail-oo1-f71.google.com [209.85.161.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213D3606A691
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213D3606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Wi3BuwYB
Received: by mail-oo1-f71.google.com with SMTP id 006d021491bc7-71beb73bc45so1419948eaf.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 15:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771871; x=1797376671; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=Wi3BuwYBc/+1cSKzYYXziBLqtpL3kMU9F5siNGB+ouNMdsj02FigvRC/+S9RZewT+k
         zq8zLGtzh1/JYzDphVZhwT3e7Ljb8ivDhOCgP7O1fMTP+tiAk2Z8Zgp6OFhou6WM3Di1
         b04kc4GPO3lBstD5tvR3KGbT5iBXpPVPsUOzPX9qIf3HZairabMdaV9j/d3lKZd9/E2l
         NQtScN/Gpy1S6TVbTXZp+R0Ag0GvafJDUkauoe1yUzegPT/64dcaVsqmRjFF95oaI/ck
         j/hAMPt0ot+sz7gN6IjOr7XZ4lZNuT/5riEVadIynXJIdIgBWGrRcLkjevLnOxBgBViU
         wGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771871; x=1797376671;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=83d5rsXl3XRZgcgD2mgd7+zlAks7KAJVQ2jSdVx+F44=;
        b=txhOEQOtgULjrX0TOisftdRPh2WHKUxmTawifioVOGaJP4EyEtHYkqjUn8cD/ZdK7N
         t0ecjGtb0hZFMZ1duDLPsop4u3VDd/gHMubLsdkJCvvyqBhqvh61DfHoDMG/DktwcQgY
         cn57dmQb/1OgTlhQcxaFEwDvOPIpo3V8hS15zyAZ7KmVOerF9WaMM76s4+XXtVsPbUNg
         doJOWpRV+A9mcPc1NHGyQBF5j2JOB73ebUlMUqvNf8O1+3xfkwmYEi2kexyBuWUZudpI
         wyg38RUMuNt/bsc0KfRUD8Hv/QSO+4EulGVToxaKWZP6DIg+0O3bbs9BuKo9XI7KM7Ak
         BiQA==
X-Forwarded-Encrypted: i=1; AL+hErHE8e0nydMKRkULBJFkKL9J2j0QCYgT3mRejd3AV3DDfRAoYqOzuyYIFuHgYjE8fiVIL8O86dj3jwg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+c0uW12ElTzrubD80lLqwoVXNV8aDEh5sBQbwdotirlxfdzFGg
	ithBLME893lGephRv/Zq6gwOf2xY7ILAaPFSq41ynwsUWyepIwWWmyGHnPLi1m7aptGIMqEnjIH
	gwg==
X-Received: from oabsq3.prod.google.com ([2002:a05:6871:8283:b0:4ad:8f23:4d1b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:8183:b0:71a:ee31:7b5b
 with SMTP id 006d021491bc7-71c1ae8a80fmr2897849eaf.3.1796771870791; Tue, 08
 Dec 2026 15:17:50 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:41 +0000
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
Message-ID: <20261208231741.1857255-3-elkin@google.com>
Subject: [PATCH v2 2/2] usb: chipidea: udc: factor out free_req_tds() helper
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

_hardware_enqueue(), _ep_nuke(), ep_free_request(), and ep_dequeue() all
open-code the same list_for_each_entry_safe() loop to free every td_node
in hwreq->tds via dma_pool_free() and kfree().

Factor this loop into a shared free_req_tds() helper (using
list_del_init() and clearing node->ptr consistently) and remove the now
unused local iterators.

No functional change intended.

Suggested-by: Xu Yang <xu.yang_2@oss.nxp.com>
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 42 +++++++++++++++-----------------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 91caaf83eea7..5ece754fe6f4 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -669,6 +669,18 @@ static void sglist_do_debounce(struct ci_hw_req *hwreq, bool copy)
 	sg_free_table(&hwreq->sgt);
 }
 
+static void free_req_tds(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
+{
+	struct td_node *node, *tmpnode;
+
+	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
+		list_del_init(&node->td);
+		node->ptr = NULL;
+		kfree(node);
+	}
+}
+
 /**
  * _hardware_enqueue: configures a request at hardware level
  * @hwep:   endpoint
@@ -796,12 +808,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	return 0;
 
 err_unmap:
-	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
-		list_del_init(&firstnode->td);
-		firstnode->ptr = NULL;
-		kfree(firstnode);
-	}
+	free_req_tds(hwep, hwreq);
 	usb_gadget_unmap_request_by_dev(ci->dev->parent,
 					&hwreq->req, hwep->dir);
 err_debounce:
@@ -933,7 +940,6 @@ static int _ep_nuke(struct ci_hw_ep *hwep)
 __releases(hwep->lock)
 __acquires(hwep->lock)
 {
-	struct td_node *node, *tmpnode;
 	if (hwep == NULL)
 		return -EINVAL;
 
@@ -945,12 +951,7 @@ __acquires(hwep->lock)
 		struct ci_hw_req *hwreq = list_entry(hwep->qh.queue.next,
 						     struct ci_hw_req, queue);
 
-		list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-			dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-			list_del_init(&node->td);
-			node->ptr = NULL;
-			kfree(node);
-		}
+		free_req_tds(hwep, hwreq);
 
 		list_del_init(&hwreq->queue);
 		hwreq->req.status = -ESHUTDOWN;
@@ -1687,7 +1688,6 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 {
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
-	struct td_node *node, *tmpnode;
 	unsigned long flags;
 
 	if (ep == NULL || req == NULL) {
@@ -1699,12 +1699,7 @@ static void ep_free_request(struct usb_ep *ep, struct usb_request *req)
 
 	spin_lock_irqsave(hwep->lock, flags);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del_init(&node->td);
-		node->ptr = NULL;
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	kfree(hwreq);
 
@@ -1746,7 +1741,6 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	struct ci_hw_ep  *hwep  = container_of(ep,  struct ci_hw_ep, ep);
 	struct ci_hw_req *hwreq = container_of(req, struct ci_hw_req, req);
 	unsigned long flags;
-	struct td_node *node, *tmpnode;
 
 	if (ep == NULL || req == NULL || hwreq->req.status != -EALREADY ||
 		hwep->ep.desc == NULL || list_empty(&hwreq->queue) ||
@@ -1757,11 +1751,7 @@ static int ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	if (hwep->ci->gadget.speed != USB_SPEED_UNKNOWN)
 		hw_ep_flush(hwep->ci, hwep->num, hwep->dir);
 
-	list_for_each_entry_safe(node, tmpnode, &hwreq->tds, td) {
-		dma_pool_free(hwep->td_pool, node->ptr, node->dma);
-		list_del(&node->td);
-		kfree(node);
-	}
+	free_req_tds(hwep, hwreq);
 
 	/* pop request */
 	list_del_init(&hwreq->queue);
-- 
2.56.1.987.g2ec0ab4260-goog

