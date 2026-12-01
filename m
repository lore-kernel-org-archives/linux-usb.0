Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135372;
	b=wJSE9LyNCsMBHF4HoroNqHEIL9XCFzmzGEouLieKHEOtBIOUIvjyydd9+2kuKiZSHKFz
	 fGB60jSRxPnJcxPfbw7vj0FLbZ2Hwpl+93BkcAnPI9E8PA8JrqkXsSvcm45zIr8eXRkHC
	 nNO5F+s3t0hnOCxi3LJwsncOGEn2VsD3d34tgJtDWlVrybiD4FIwF4VUNMJmkCl3fzpD7
	 53sEq+T6ZeWCzCXEse1xO8h3biRWM4Prgxn/bWX2shm87SFFAr23c7VrpxnqjvTsxlxsc
	 gId4isFCjkAeaprNbCXikY6Qukj6b4ZBRflb0bNL/Oigf3Ltxuv+uBnzvaE7UoJ2rQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WRogYxPmuBEIK3ML/ErvSwlcE1EppSl3ZkozR5Kw0zc=;
	b=W/1n/0VLSbj4v078yN8uqipM2HmsGFBvmT/Y13qeDEDqLAzpHmz+NSZS/VSHZ0QalK/F
	 eepeTgKWvdHaOPCP/Or86vbOueryQ5VBLn4VNLZ+dqvDl82uD43hj2yqQBg+eqnHapJgx
	 Ab5wDpvhvHqbSVcmMatPBiUJLsISQ/vZtXs1CD+5R8+yivyDWWRUaMxcSBpzfQmpAREYF
	 0MGfgUoM6vZ32vr1A6wN/zd8dwWJClXtFf7lumblUosOBUUqtIX76Jw82bOC8vMedAb69
	 LwX23YHX7kC+U/HmQu3jppW1R5vCzDLZ6iawD6++AwBvFrpm5nHa7D1xGvw0bjbZfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=k8OguuMu;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D46606A681
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 14:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9D46606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=k8OguuMu
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso84377745e9.2
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 06:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1796135368; x=1796740168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WRogYxPmuBEIK3ML/ErvSwlcE1EppSl3ZkozR5Kw0zc=;
        b=k8OguuMuWIzETjBhyz/QY9QEoTaArLGOmgNry2MrNBwVRECPn9NlSOlcAYSR1PM4aT
         l/93nCXdKDGU9Kk/HQ3LTXCSqgJWWd+B4adTlUge+OKJOaE8R5OAZsTAt04vpEoqcMxP
         PBRQ1LIkMAS/ejLVaStQSp7Lh7pKvfGtCbVy0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135368; x=1796740168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WRogYxPmuBEIK3ML/ErvSwlcE1EppSl3ZkozR5Kw0zc=;
        b=hy1iSNWn+3az/nC5BKiyQDijpjWlaKdaqXDvhY1410i/4b4qDHa3kUBZDmhh+P6hBK
         D9oKF+aoo0/f28Xwycv2ijZffjyo81micFNSB97B1JnRCSRcarLNFwReAkRC3FQyAG/J
         8oXd/AyBJnHCPceSjCJlJbF9dXTqV0Bi1x30XE5KEGjt6ZGl5TgBtqmRqVPfOiUHHUvs
         FhcZ/fG1+drsF1eHA9MQsq1OhORDs04ACTdP4YHeGeQ1Mv0+Z7frdloUcWPo/Z6ZMnOa
         N2TRZniZss9A1l0K8oesc38KQVI3+sHCIg0p90Wh+Yi0qIQdqjlyJGWMBhrtiA/Gi8qh
         p5Rg==
X-Gm-Message-State: APuU4Z+5iUzby/uYO0g0ZC7vt6TisLf45lt92X8SAv1V0/8Vo1e0gvh5
	Fd2U9o+tl3XwHo02an8fKCZRZCLfxC3KT/TMoxoBdm6trJw2ZDuCwDOmPosxPRi1BaY=
X-Gm-Gg: AZFdTZcQozDZYVb75HIAp+58WGXF42+QuLHUeSKzokRQ81DcAAQjpFh2qKd/GRkQRDl
	cAYSPdn4T6tEeau2ifYx+tAquzham5dGxvPLlvtWns7n9gi4WgLWoQREEAuUSVKDy79C8ZzBJ+C
	ZBpGZ1RTNEOsim41RLZqE1OQtRpm3+52DdLloB0ijq20QVcFrKsSo9V+oLjTubI0ljrm+XjmLEV
	s+nDJ8/6xlerf99whdbaR1mW3hePc1Xgz7ojTubI+qZBmRFFkSzeKv9HbvRmlmH/KAPr6oPA+yS
	bx+bjsGy2vdP0TTJ8JB+e6DP0CZMfmVHbdKIsC5Xa1paEiAMsEfbHjKfs5Db+2iJLq3fiCpoTJu
	0GSbRWP9mON5cnJETl/Sy0eLrw+RIlzgd1vznQUrjBmjV+epPxAJzk2LW1I+3QuWHEbJX6Goauj
	OUcDVVIlRfi3kBeS2gM+/u0iOzY5cL5SQ38ClgoS1loc2uRF1cAwfhErv0xMMv0NoIwneOhgKjp
	VpK52OScXCgfaZeXtUu4gHcKFI2Hnhqq9rYJVEy/Kj7sDZB9RaSp4hm1K63/pd+ZbKxAo0U1Mjz
	c+AssdEalde8Z3M4qswRRjaka3xEY53RXATxw91Mfijy4Nnl2+cIcrpJeVkkGfKk1shbrL1L59Z
	VWMYvcMALhBOI1aZXTD/FsV6qDJRGKDa5exYeAYTo3em3ryfCj3xQ0jweRh3mBG1Jh/8AWkQEd8
	+NqX522D9g7EoR7ePTb5+sVKvkZKD0F9bV3KYurBCE8Kk=
X-Received: by 2002:a05:600c:46d0:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bb88817eb2mr764469965e9.19.1796135364321;
        Tue, 01 Dec 2026 06:29:24 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a3a3dsm1011034555e9.10.2026.12.01.06.29.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:29:23 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v3 1/3] usb: dwc2: gadget: restart descriptor DMA isochronous OUT endpoints after BNA
Date: Tue,  1 Dec 2026 16:29:17 +0200
Message-ID: <20261201142920.49830-2-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261201142920.49830-1-vadim@yuzi.co>
References: <20261201142920.49830-1-vadim@yuzi.co>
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

In descriptor DMA mode the core stops an isochronous endpoint when it
reaches a descriptor that is not ready (BNA), for example after an
interrupt latency longer than the queued requests cover.
dwc2_gadget_handle_isoc_bna() resets the endpoint and leaves the restart
to the next OUTTKNEPDIS. On a Sophgo SG2002 (DWC_otg 4.20a) that
interrupt does not come. The core keeps the OUT packet that met the BNA,
shows the endpoint as disabled, and tries the descriptor at the start of
the chain again and again, raising BNA each time, as fast as the handler
clears it.

With a UAC1 capture endpoint and eight requests queued, one 8 ms
interrupt latency (a line printed on the 115200 baud serial console)
caused one BNA. The endpoint stayed disabled and the BNA interrupt kept
the CPU busy until the host gave up and reset the port, which took the
other functions of the composite gadget down as well.

An endpoint-disabled interrupt after the BNA makes it worse:
dwc2_gadget_handle_ep_disabled() has an isochronous part written for
buffer DMA, which completes requests frame by frame and advances
target_frame up to the current frame. That moves target_frame off
TARGET_FRAME_INITIAL, and the OUT token handler then takes the chain for
running and never restarts it.

So restart an OUT endpoint from the BNA handler, and from the
endpoint-disabled handler when it finds the endpoint disabled with
requests queued, and do not run the buffer DMA completion in descriptor
DMA mode. IN endpoints keep restarting on the next NAK.

The restart has to deal with the packet the core holds. The core takes
the descriptor at the start of the chain the moment it is host ready,
before the endpoint is enabled, writes the packet to it and then stops:
a chain that is enabled after that takes one packet at most and raises
BNA on the next. Traced on the SG2002, a restart that just rebuilt the
chain and enabled the endpoint gave one BNA and one restart for every
packet from then on, about 2000 interrupts a second, with the audio
mostly intact; and since the chain is filled front to back, the core
took descriptor 0 while it still carried the L bit.

Therefore keep descriptor 0 host busy while the chain is filled, write
the chain address, and only then mark descriptor 0 host ready. If the
core takes it before the endpoint is enabled, wait for the packet to
land, give its request back, and build the chain once more: no packet
is waiting for that one, and it starts like the first chain of a
stream. If the packet has not landed after 100 us, warn and leave
descriptor 0 to the core: the chain is enabled as it is, the packet
completes as its first, and the BNA on the next descriptor restarts
the endpoint again. Rebuilding the chain over a descriptor the core is
still writing would lose the packet or its status. The waits are
bounded: 10 us when the core holds no packet, 110 us when it does,
once per restart.

The BNA handler must not flush the Rx FIFO for this. The FIFO is shared
by all OUT endpoints and nothing stops the host: when an OUT token
arrived while the handler ran, the flush left the core with a FIFO it
never drained again. GINTSTS.RXFLVL stayed set, every isochronous OUT
packet was dropped with OUTTKNEPDIS and no XferCompl, and bulk OUT on
the mass storage function was NAKed until its host driver timed out
and reset the port, after which EP0 did not answer. That happened about
once in 100 BNAs here. The flush does not drop the packet that met the
BNA either; the core delivers it to the new chain all the same. So
drop the flush.

A BNA can also arrive in the same interrupt as the endpoint-disabled,
OUT token or NAK interrupt that starts a chain, and since the core
keeps raising it, one is latched just before the restart and seen
after it. Handle BNA before those interrupts, and ignore a BNA for an
OUT endpoint that is enabled, so that the BNA handler never gives back
a request of a running chain or resets the endpoint state under it.

For an OUT endpoint the BNA handler gives no request back. The held
packet goes to descriptor 0 of the new chain, which belongs to the
request at the head of the queue; giving that request back first, as
dwc2 did, completed it empty and moved the packet to the next one. If
no request is queued at the BNA, or the held packet took the last one,
nothing can be started and no OUTTKNEPDIS follows, so mark the endpoint
stopped and restart it from dwc2_hsotg_ep_queue() when a request
arrives. IN endpoints keep giving the request back.

While it holds the packet, the core raises BNA again as fast as the
handler clears it. On the SG2002, with the function's requests held
back for 20 ms by a test hook, that was 1.8 million BNA interrupts in
about a second, and the work item that was to queue the next request
did not run before the host reset the port. So mask the endpoint's
interrupts while it is stopped this way, and unmask them when the chain
is started again. The BNA latched meanwhile is then seen with the
endpoint enabled and ignored.

A function driver may queue a request from the completion of another,
as f_uac1 does, and completions run while the endpoint is stopped:
those of packets that completed in the same interrupt as the BNA, and
the one of the held packet. If next_desc is 0 at that moment, the queue
call fills descriptor 0 and marks it host ready, and the core takes it
for the held packet before the chain is built. So in
dwc2_hsotg_ep_queue() keep descriptor 0 host busy while an OUT endpoint
is disabled, reset the endpoint state in the BNA handler before
anything is given back, and take the chain as not running while the
request of the held packet is given back, so that those requests only
add to the queue.

With descriptor 0 host busy the fill function does not see a chain that
is full. Stop filling when next_desc has wrapped to 0; otherwise more
requests queued than the chain has descriptors would overwrite
descriptor 0 and the ones after it.

Before the state is reset, packets that completed before the BNA but
whose XferCompl was not seen yet are given back, so that the rebuilt
chain does not reuse their requests. That is done only while a chain
runs: after a reset compl_desc points at descriptors left over from the
last chain, which may still read DMA done. dwc2_hsotg_ep_disable()
clears the stopped mark and the target frame before it kills the
requests, so that one queued from those completions neither restarts the
endpoint nor goes into its chain.

Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")
Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>
---
 drivers/usb/dwc2/core.h   |   5 +
 drivers/usb/dwc2/gadget.c | 302 +++++++++++++++++++++++++++++++++++---
 2 files changed, 289 insertions(+), 18 deletions(-)

diff --git a/drivers/usb/dwc2/core.h b/drivers/usb/dwc2/core.h
index 015a5fb7842d..165ed6da348f 100644
--- a/drivers/usb/dwc2/core.h
+++ b/drivers/usb/dwc2/core.h
@@ -106,6 +106,10 @@ struct dwc2_hsotg_req;
  * @last_load: The offset of data for the last start of request.
  * @size_loaded: The last loaded size for DxEPTSIZE for periodic IN
  * @target_frame: Targeted frame num to setup next ISOC transfer
+ * @isoc_out_stopped: Descriptor DMA isochronous OUT endpoint stopped after a
+ *                    BNA with no request left to restart it with; its
+ *                    interrupts are masked and the next request queued
+ *                    restarts it.
  * @frame_overrun: Indicates SOF number overrun in DSTS
  *
  * This is the driver's state for each registered endpoint, allowing it
@@ -145,6 +149,7 @@ struct dwc2_hsotg_ep {
 	unsigned int            isochronous:1;
 	unsigned int            send_zlp:1;
 	unsigned int            wedged:1;
+	unsigned int            isoc_out_stopped:1;
 	unsigned int            target_frame;
 #define TARGET_FRAME_INITIAL   0xFFFFFFFF
 	bool			frame_overrun;
diff --git a/drivers/usb/dwc2/gadget.c b/drivers/usb/dwc2/gadget.c
index 6c8a9f05fff0..8ca0667b4c85 100644
--- a/drivers/usb/dwc2/gadget.c
+++ b/drivers/usb/dwc2/gadget.c
@@ -218,6 +218,31 @@ static void dwc2_hsotg_ctrl_epint(struct dwc2_hsotg *hsotg,
 	local_irq_restore(flags);
 }
 
+/*
+ * dwc2_gadget_isoc_out_stop - leave a descriptor DMA isochronous OUT endpoint
+ * stopped until a request is queued.
+ * @hs_ep: The endpoint, disabled after a BNA, with no request to restart it.
+ *
+ * While the core holds the packet that met the BNA it raises BNA again as
+ * fast as the handler clears it, which keeps the CPU from the function that
+ * would queue the next request. Mask the endpoint's interrupts until
+ * dwc2_gadget_isoc_out_unstop(); a BNA latched meanwhile is then seen with
+ * the new chain enabled and ignored.
+ */
+static void dwc2_gadget_isoc_out_stop(struct dwc2_hsotg_ep *hs_ep)
+{
+	hs_ep->isoc_out_stopped = 1;
+	dwc2_hsotg_ctrl_epint(hs_ep->parent, hs_ep->index, 0, 0);
+}
+
+static void dwc2_gadget_isoc_out_unstop(struct dwc2_hsotg_ep *hs_ep)
+{
+	if (!hs_ep->isoc_out_stopped)
+		return;
+	hs_ep->isoc_out_stopped = 0;
+	dwc2_hsotg_ctrl_epint(hs_ep->parent, hs_ep->index, 0, 1);
+}
+
 /**
  * dwc2_hsotg_tx_fifo_count - return count of TX FIFOs in device mode
  *
@@ -900,6 +925,7 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
  * @hs_ep: The isochronous endpoint.
  * @dma_buff: usb requests dma buffer.
  * @len: usb request transfer length.
+ * @hold: leave the descriptor host busy; the caller marks it host ready.
  *
  * Fills next free descriptor with the data of the arrived usb request,
  * frame info, sets Last and IOC bits increments next_desc. If filled
@@ -907,7 +933,8 @@ static void dwc2_gadget_config_nonisoc_xfer_ddma(struct dwc2_hsotg_ep *hs_ep,
  * status.
  */
 static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
-				      dma_addr_t dma_buff, unsigned int len)
+				      dma_addr_t dma_buff, unsigned int len,
+				      bool hold)
 {
 	struct dwc2_dma_desc *desc;
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
@@ -956,7 +983,8 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	}
 
 	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
-	desc->status |= (DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT);
+	desc->status |= (hold ? DEV_DMA_BUFF_STS_HBUSY :
+				DEV_DMA_BUFF_STS_HREADY) << DEV_DMA_BUFF_STS_SHIFT;
 
 	/* Increment frame number by interval for IN */
 	if (hs_ep->dir_in)
@@ -970,6 +998,71 @@ static int dwc2_gadget_fill_isoc_desc(struct dwc2_hsotg_ep *hs_ep,
 	return 0;
 }
 
+static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep);
+
+/*
+ * dwc2_gadget_isoc_out_held_packet - let the core finish an OUT packet it
+ * holds from before a BNA.
+ * @hs_ep: The isochronous OUT endpoint, its new chain written and descriptor 0
+ * just marked host ready, the endpoint not enabled yet.
+ *
+ * A packet that met a descriptor that was not ready stays with the core. The
+ * core raises BNA, shows the endpoint as disabled, and keeps trying the
+ * descriptor at the start of the chain. As soon as that one is host ready the
+ * core writes the packet to it, without the endpoint being enabled, and then
+ * stops: a chain enabled after that takes no further packet. So wait for the
+ * packet to land and give its request back. The caller then starts a new
+ * chain, which no packet is waiting for.
+ *
+ * If the packet has not landed within 100 us, the descriptor is left to the
+ * core: the caller enables the chain as it is, the packet completes as the
+ * first of it, and a BNA on the next descriptor restarts the endpoint again.
+ *
+ * Return: true if the core took descriptor 0 and wrote the packet to it.
+ */
+static bool dwc2_gadget_isoc_out_held_packet(struct dwc2_hsotg_ep *hs_ep)
+{
+	struct dwc2_dma_desc *desc = &hs_ep->desc_list[0];
+	u32 target_frame;
+	int i;
+
+	/* The core takes the descriptor within a few bus cycles, if at all. */
+	for (i = 0; i < 10; i++) {
+		if (READ_ONCE(desc->status) >> DEV_DMA_BUFF_STS_SHIFT !=
+		    DEV_DMA_BUFF_STS_HREADY)
+			break;
+		udelay(1);
+	}
+	if (i == 10)
+		return false;
+
+	/* One packet of at most 1024 bytes: the DMA takes microseconds. */
+	for (i = 0; i < 100; i++) {
+		if (READ_ONCE(desc->status) >> DEV_DMA_BUFF_STS_SHIFT ==
+		    DEV_DMA_BUFF_STS_DMADONE)
+			break;
+		udelay(1);
+	}
+	if (i == 100) {
+		dev_warn_ratelimited(hs_ep->parent->dev,
+				     "%s: held packet not written in 100 us\n",
+				     hs_ep->ep.name);
+		return false;
+	}
+
+	/*
+	 * The completion may queue a request. Keep it out of this chain,
+	 * which the caller builds again: as long as target_frame is initial,
+	 * dwc2_hsotg_ep_queue() only adds the request to the queue.
+	 */
+	target_frame = hs_ep->target_frame;
+	hs_ep->target_frame = TARGET_FRAME_INITIAL;
+	dwc2_gadget_complete_isoc_request_ddma(hs_ep);
+	hs_ep->target_frame = target_frame;
+
+	return true;
+}
+
 /*
  * dwc2_gadget_start_isoc_ddma - start isochronous transfer in DDMA
  * @hs_ep: The isochronous endpoint.
@@ -982,6 +1075,7 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
 	struct dwc2_hsotg_req *hs_req, *treq;
 	int index = hs_ep->index;
+	bool again = false;
 	int ret;
 	int i;
 	u32 dma_reg;
@@ -989,8 +1083,16 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	u32 ctrl;
 	struct dwc2_dma_desc *desc;
 
+restart:
 	if (list_empty(&hs_ep->queue)) {
 		hs_ep->target_frame = TARGET_FRAME_INITIAL;
+		/*
+		 * The held packet took the last queued request. The endpoint
+		 * is stopped with nothing to restart it, as after a BNA with
+		 * an empty queue: let the next request queued restart it.
+		 */
+		if (again)
+			dwc2_gadget_isoc_out_stop(hs_ep);
 		dev_dbg(hsotg->dev, "%s: No requests in queue\n", __func__);
 		return;
 	}
@@ -1003,6 +1105,12 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 				    << DEV_DMA_BUFF_STS_SHIFT);
 	}
 
+	/*
+	 * Descriptor 0 stays host busy until the rest of the chain is written
+	 * and the chain address is set. After a BNA the core may take it the
+	 * moment it is host ready, see dwc2_gadget_isoc_out_held_packet(), and
+	 * must not find it as the last of a chain that is still being built.
+	 */
 	hs_ep->next_desc = 0;
 	list_for_each_entry_safe(hs_req, treq, &hs_ep->queue, queue) {
 		dma_addr_t dma_addr = hs_req->req.dma;
@@ -1012,8 +1120,14 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 			dma_addr = sg_dma_address(hs_req->req.sg);
 		}
 		ret = dwc2_gadget_fill_isoc_desc(hs_ep, dma_addr,
-						 hs_req->req.length);
-		if (ret)
+						 hs_req->req.length,
+						 !hs_ep->next_desc);
+		/*
+		 * Stop when the chain is full and next_desc has wrapped:
+		 * descriptor 0 is still host busy here, so the next call
+		 * would not see the chain as full and would fill it again.
+		 */
+		if (ret || !hs_ep->next_desc)
 			break;
 	}
 
@@ -1024,12 +1138,24 @@ static void dwc2_gadget_start_isoc_ddma(struct dwc2_hsotg_ep *hs_ep)
 	/* write descriptor chain address to control register */
 	dwc2_writel(hsotg, hs_ep->desc_list_dma, dma_reg);
 
+	desc = &hs_ep->desc_list[0];
+	desc->status &= ~DEV_DMA_BUFF_STS_MASK;
+	desc->status |= DEV_DMA_BUFF_STS_HREADY << DEV_DMA_BUFF_STS_SHIFT;
+
+	if (!hs_ep->dir_in && !again &&
+	    dwc2_gadget_isoc_out_held_packet(hs_ep)) {
+		again = true;
+		goto restart;
+	}
+
+	dwc2_gadget_isoc_out_unstop(hs_ep);
 	ctrl = dwc2_readl(hsotg, depctl);
 	ctrl |= DXEPCTL_EPENA | DXEPCTL_CNAK;
 	dwc2_writel(hsotg, ctrl, depctl);
 }
 
 static bool dwc2_gadget_target_frame_elapsed(struct dwc2_hsotg_ep *hs_ep);
+static void dwc2_gadget_restart_isoc_out_ddma(struct dwc2_hsotg_ep *hs_ep);
 static void dwc2_hsotg_complete_request(struct dwc2_hsotg *hsotg,
 					struct dwc2_hsotg_ep *hs_ep,
 				       struct dwc2_hsotg_req *hs_req,
@@ -1485,13 +1611,32 @@ static int dwc2_hsotg_ep_queue(struct usb_ep *ep, struct usb_request *req,
 	if (using_desc_dma(hs) && hs_ep->isochronous) {
 		if (hs_ep->target_frame != TARGET_FRAME_INITIAL) {
 			dma_addr_t dma_addr = hs_req->req.dma;
+			bool hold;
 
 			if (hs_req->req.num_sgs) {
 				WARN_ON(hs_req->req.num_sgs > 1);
 				dma_addr = sg_dma_address(hs_req->req.sg);
 			}
+
+			/*
+			 * After a BNA the core retries descriptor 0 for the
+			 * packet it holds. Until the BNA handler has built
+			 * the chain again, a request queued from a completion
+			 * must not make that descriptor host ready, see
+			 * dwc2_gadget_isoc_out_held_packet().
+			 */
+			hold = !hs_ep->dir_in && !hs_ep->next_desc &&
+			       !(dwc2_readl(hs, DOEPCTL(hs_ep->index)) &
+				 DXEPCTL_EPENA);
 			dwc2_gadget_fill_isoc_desc(hs_ep, dma_addr,
-						   hs_req->req.length);
+						   hs_req->req.length, hold);
+		} else if (hs_ep->isoc_out_stopped) {
+			/*
+			 * A BNA stopped this OUT endpoint with nothing to
+			 * restart it with. No OUTTKNEPDIS follows a BNA, so
+			 * start the chain now.
+			 */
+			dwc2_gadget_restart_isoc_out_ddma(hs_ep);
 		}
 		return 0;
 	}
@@ -2259,26 +2404,102 @@ static void dwc2_gadget_complete_isoc_request_ddma(struct dwc2_hsotg_ep *hs_ep)
 	}
 }
 
+/*
+ * dwc2_gadget_restart_isoc_out_ddma - build the chain of a disabled ISOC OUT
+ * endpoint again from its queue and enable it.
+ * @hs_ep: The isochronous OUT endpoint, in its initial state.
+ *
+ * After a BNA the core keeps raising BNA for the endpoint, as fast as the
+ * handler clears it, and no OUTTKNEPDIS comes to restart the chain. So the
+ * chain is restarted here at once.
+ */
+static void dwc2_gadget_restart_isoc_out_ddma(struct dwc2_hsotg_ep *hs_ep)
+{
+	struct dwc2_hsotg *hsotg = hs_ep->parent;
+
+	if (hs_ep->dir_in || list_empty(&hs_ep->queue) ||
+	    hs_ep->target_frame != TARGET_FRAME_INITIAL ||
+	    dwc2_readl(hsotg, DOEPCTL(hs_ep->index)) & DXEPCTL_EPENA)
+		return;
+
+	/*
+	 * Clear the mark first: a request queued from the completion of the
+	 * held packet must only be added to the queue, not start a restart of
+	 * its own inside this one.
+	 */
+	dwc2_gadget_isoc_out_unstop(hs_ep);
+	hs_ep->target_frame = dwc2_hsotg_read_frameno(hsotg);
+	dwc2_gadget_start_isoc_ddma(hs_ep);
+}
+
 /*
  * dwc2_gadget_handle_isoc_bna - handle BNA interrupt for ISOC.
  * @hs_ep: The isochronous endpoint.
  *
- * If EP ISOC OUT then need to flush RX FIFO to remove source of BNA
- * interrupt. Reset target frame and next_desc to allow to start
- * ISOC's on NAK interrupt for IN direction or on OUTTKNEPDIS
- * interrupt for OUT direction.
+ * Reset target frame and next_desc. For an IN endpoint, give back the request
+ * that met the BNA; the endpoint starts again on the next NAK interrupt.
+ *
+ * An OUT endpoint is restarted here, see dwc2_gadget_restart_isoc_out_ddma(),
+ * and no request is given back: the core holds the packet that met the BNA
+ * and writes it to descriptor 0 of the new chain, which belongs to the
+ * request at the head of the queue, see dwc2_gadget_isoc_out_held_packet().
+ * Giving that request back first would complete it empty, and the packet
+ * would land in the next one. With no request queued the endpoint stays
+ * stopped until dwc2_hsotg_ep_queue() restarts it.
+ *
+ * The Rx FIFO is not flushed for an OUT endpoint. It is shared by all OUT
+ * endpoints and the host goes on sending, so a flush here can hit a packet
+ * that is being received, after which the core no longer drains the FIFO.
+ * The packet that met the BNA is not dropped by a flush either: the core
+ * holds it and writes it to the first descriptor of the new chain.
  */
 static void dwc2_gadget_handle_isoc_bna(struct dwc2_hsotg_ep *hs_ep)
 {
 	struct dwc2_hsotg *hsotg = hs_ep->parent;
+	bool running;
 
-	if (!hs_ep->dir_in)
-		dwc2_flush_rx_fifo(hsotg);
-	dwc2_hsotg_complete_request(hsotg, hs_ep, get_ep_head(hs_ep), 0);
+	/*
+	 * The core disables an OUT endpoint that raises BNA and goes on
+	 * raising BNA for it until it is enabled again. So a BNA can be
+	 * latched between the moment the interrupt handler clears DOEPINT and
+	 * the restart below, and is then seen with the new chain running.
+	 * Leave that chain alone. If the endpoint is still about to be
+	 * disabled, the endpoint-disabled interrupt or the next BNA restarts
+	 * it.
+	 */
+	if (!hs_ep->dir_in &&
+	    dwc2_readl(hsotg, DOEPCTL(hs_ep->index)) & DXEPCTL_EPENA)
+		return;
 
+	/*
+	 * Reset the state before the request is given back. Its completion
+	 * may queue a request, and that one must go to the queue only, not
+	 * to a descriptor of the chain that has stopped: for an OUT endpoint
+	 * the core would take descriptor 0 for the packet it holds.
+	 *
+	 * Packets that completed before the BNA but whose XferCompl was not
+	 * yet seen are given back first; the chain is built again from the
+	 * queue below. That is done only while a chain runs: once the state
+	 * has been reset, compl_desc no longer points into the chain the core
+	 * used, and the descriptors there are left over from it.
+	 */
+	running = hs_ep->target_frame != TARGET_FRAME_INITIAL;
 	hs_ep->target_frame = TARGET_FRAME_INITIAL;
+	if (!hs_ep->dir_in && running)
+		dwc2_gadget_complete_isoc_request_ddma(hs_ep);
 	hs_ep->next_desc = 0;
 	hs_ep->compl_desc = 0;
+
+	if (hs_ep->dir_in) {
+		dwc2_hsotg_complete_request(hsotg, hs_ep, get_ep_head(hs_ep),
+					    0);
+		return;
+	}
+
+	if (list_empty(&hs_ep->queue))
+		dwc2_gadget_isoc_out_stop(hs_ep);
+	else
+		dwc2_gadget_restart_isoc_out_ddma(hs_ep);
 }
 
 /**
@@ -2902,6 +3123,36 @@ static void dwc2_gadget_handle_ep_disabled(struct dwc2_hsotg_ep *hs_ep)
 	if (!hs_ep->isochronous)
 		return;
 
+	/*
+	 * In descriptor DMA the requests sit in the descriptor chain rather
+	 * than one per frame, so the frame by frame completion below does not
+	 * apply. The core disables an isochronous endpoint by itself when it
+	 * meets a descriptor that was not filled in time (BNA). Put such an
+	 * endpoint back in its initial state and build the chain again from
+	 * the queue: at once for OUT, on the next NAK for IN. The loop below
+	 * would move target_frame off TARGET_FRAME_INITIAL, which tells the
+	 * token handlers that a chain runs: the endpoint then stays disabled
+	 * for good, and every request queued again goes into a dead chain.
+	 */
+	if (using_desc_dma(hsotg)) {
+		if (!(dwc2_readl(hsotg, epctl_reg) & DXEPCTL_EPENA)) {
+			/* As in dwc2_gadget_handle_isoc_bna(). */
+			bool running = hs_ep->target_frame !=
+				       TARGET_FRAME_INITIAL;
+
+			hs_ep->target_frame = TARGET_FRAME_INITIAL;
+			if (!hs_ep->dir_in && running)
+				dwc2_gadget_complete_isoc_request_ddma(hs_ep);
+			hs_ep->next_desc = 0;
+			hs_ep->compl_desc = 0;
+			if (!hs_ep->dir_in && list_empty(&hs_ep->queue))
+				dwc2_gadget_isoc_out_stop(hs_ep);
+			else
+				dwc2_gadget_restart_isoc_out_ddma(hs_ep);
+		}
+		return;
+	}
+
 	if (list_empty(&hs_ep->queue)) {
 		dev_dbg(hsotg->dev, "%s: complete_ep 0x%p, ep->queue empty!\n",
 			__func__, hs_ep);
@@ -3151,6 +3402,19 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 		}
 	}
 
+	/*
+	 * Handle BNA before the endpoint-disabled, OUT token and NAK
+	 * interrupts that can come with it. Those handlers start a new chain
+	 * for an isochronous endpoint in descriptor DMA mode, and the BNA
+	 * handler must not then give back a request of the running chain and
+	 * reset the endpoint state under it.
+	 */
+	if (ints & DXEPINT_BNAINTR) {
+		dev_dbg(hsotg->dev, "%s: BNA interrupt\n", __func__);
+		if (hs_ep->isochronous)
+			dwc2_gadget_handle_isoc_bna(hs_ep);
+	}
+
 	if (ints & DXEPINT_EPDISBLD)
 		dwc2_gadget_handle_ep_disabled(hs_ep);
 
@@ -3208,12 +3472,6 @@ static void dwc2_hsotg_epint(struct dwc2_hsotg *hsotg, unsigned int idx,
 	if (ints & DXEPINT_BACK2BACKSETUP)
 		dev_dbg(hsotg->dev, "%s: B2BSetup/INEPNakEff\n", __func__);
 
-	if (ints & DXEPINT_BNAINTR) {
-		dev_dbg(hsotg->dev, "%s: BNA interrupt\n", __func__);
-		if (hs_ep->isochronous)
-			dwc2_gadget_handle_isoc_bna(hs_ep);
-	}
-
 	if (dir_in && !hs_ep->isochronous) {
 		/* not sure if this is important, but we'll clear it anyway */
 		if (ints & DXEPINT_INTKNTXFEMP) {
@@ -4187,6 +4445,7 @@ static int dwc2_hsotg_ep_enable(struct usb_ep *ep,
 		hs_ep->target_frame = TARGET_FRAME_INITIAL;
 		hs_ep->next_desc = 0;
 		hs_ep->compl_desc = 0;
+		hs_ep->isoc_out_stopped = 0;
 		if (dir_in) {
 			hs_ep->periodic = 1;
 			mask = dwc2_readl(hsotg, DIEPMSK);
@@ -4346,6 +4605,13 @@ static int dwc2_hsotg_ep_disable(struct usb_ep *ep)
 	/* disable endpoint interrupts */
 	dwc2_hsotg_ctrl_epint(hsotg, hs_ep->index, hs_ep->dir_in, 0);
 
+	/*
+	 * A request queued from a completion below must not restart the
+	 * endpoint or go into its descriptor chain.
+	 */
+	hs_ep->isoc_out_stopped = 0;
+	hs_ep->target_frame = TARGET_FRAME_INITIAL;
+
 	/* terminate all requests with shutdown */
 	kill_all_requests(hsotg, hs_ep, -ESHUTDOWN);
 
-- 
2.56.1.windows.1

