Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798735480;
	b=OzZBMxnBRbppw2FbYlnbwTQGk8FzdLF3677iI9Mm5P6BrxFAnP2cVznuXJcpFQ7bM2yI
	 YyeJX/G/9ls9jvdDRqoDaZGiT9bNplEnTh31oYOBZJFOC7Q3af1NF7rYJBj6vIpzRkP6e
	 X2K8zasCwfG6X+qyRWjXaoAE4yRx2V/gHPTVjZOjWwK0Iz8ZiVkmW/p1p66SYAvSsV9Fi
	 QDVpwTR2pP6YjmwkpDrocGPlwUSoF+RVPQHk+TghNwZTy40RfXQ5+eDvk9B4KQC0JZMDt
	 5LeQO93uPp/0KTVBPikueg93ZwTw98/A884EA2Av1rfBmW7a6j8JK+4+oseX+GJb+Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798735480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fhfxOjSba7YwBPmrbVaRd6y2k5HMKroHtdHLcxVlSsU=;
	b=gIJdAK0lTPDnRrdRoyH5m+RukguKWfTmc5yl72DGfXJ8m399RvHyHKfgqIMcOsELAJUQ
	 96Xx0zlPAXIsjKNJjGS6P5diuKoVzBdMse1iY2FP5/CkwGKCn3fO5Cn2SdADklilzeHjp
	 t92O6DfmU9EiS5b9vCOe9uwBd4lym32IZkulvewIpJGIDZJ4Jnygj/5t0Qx6HUQ/62lvx
	 I34QMcgQ8QjCs8CeEQg2nTDr8dVzQK1ID791gnu8ToL3/KQBdVI0iEYGXdVK2/SsorQJp
	 Nir8+dZvAsjHReJwhANsXZ2BBWONoDR7N/mDU/YI/RO5BZvdLVxBb9MWVDixKuePMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=BltXm5DR;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDD3606A31F
	for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 16:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=BltXm5DR
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94f7bb4890dso1325300485a.1
        for <linux-usb@vger.kernel.org>; Thu, 31 Dec 2026 08:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798735479; x=1799340279; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fhfxOjSba7YwBPmrbVaRd6y2k5HMKroHtdHLcxVlSsU=;
        b=BltXm5DRVYjZJ/Pno2KAqlplU9X2SZyZIUOj82BO6nPFe4wEhqyYnozum1OPhJlT5d
         F7f+b/NWGhyPfzjN1ef1T/hTPFKc9Jgise7Rl1iZeWMhdobijTg22frhDan+aGHsB/rs
         WMVKgkV+TC/h8wszlwD2H9lp0JglqM0mNKAZAR8tN87zMQZInXmXkZnUvZeUrev3TqHs
         pmYfqG1lWZhA86YbCpF76r/1SQA6M3ijcnr/4iZpMuxoIOHaNUs9VQqRRI3O2ajHH+F9
         1AQ62u7KeN2bkPCf3J70fUMlV2Pcjhwt07s3kV8YlC5l/sz6v5xKl/zrLCi/FiBxJTKQ
         /BFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798735479; x=1799340279;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhfxOjSba7YwBPmrbVaRd6y2k5HMKroHtdHLcxVlSsU=;
        b=CED1HDcH67w7RYTH6OhwIGMvWUqL4TL47SzQTLGxPFtL5zfHJR36tE+4w0qno4I7cv
         fzgv/DIVmxWn6x1fgL9qQ4ebibixvnh3Pwmdm+2MzxtN+RCw/WMotVu1WZ39CEolOVNs
         lnZOzDyxPwN5KrMM0T3lUY3aAipFLfhez82oYmY3HL5wSuI1GKcvkqpB26mtYo5196OZ
         SoHL7oIJQM63xuaSbpcaZUcrV/74tL0HElT9lIHTAoM6tiJKRZql4A80/RqLbF+HPBxY
         j03haqvlwr1qoeFIlZ5Sa8vLzbfC5SIPPS0XZYGEPNlrUV4aFkGKLNbwMHwYW5Eoq8GI
         DeWA==
X-Gm-Message-State: AB4q+uGXQl6qIvWNAI2eHP2EvRpj9KX4RyhfRcXqB33o1nAPLT3FSOiB
	XqDUr7pepRPZF/5e8+YiZ9dsnXFbp3pQN/bbcynd+eCGRXSD5tSFnczpA40VgMMWt67gpGny1fZ
	9JBFiXA==
X-Gm-Gg: AZFdTZdGj5PWK42KVLbZbhlxx333YayrSvBiRa8OP5BZIHb/3RDCVwKsU3Q3WQ6Rv8w
	/l4CW9cZRjcH8MLPG8ADPipky22IEBvvuwgUL+Yet5YTZn3aNQblwU8yg1RxTxxTYSypazNnx4v
	90HykWirwJlRlEN466vbZtY+kWocGI9X6FXhE+hwHlir4qo8pSa1JV0he/LApdlQZDIyp3PgXZn
	fZU2avCwg9p77oTzmzexNehKJlH3Dqd/DZoWVwfXdS8NAGAlicBWH22+CHr0oFpk3apSrJonCpZ
	nVZ+Vfz+V1TbQolzIt6sbV3t7zi5VgSJTIpftyDpTu7EZs5f0TD2fPKHVXDXCbNKT3hC2KL3DaC
	44E3+KlKUasgOwxh4wjJAGb8Cfqf5FaXS54G9+riIvQj+v1XTlctW/kl1oZMCtZ2idrzS92FD8d
	mr1o/QxBb5j2ddzN7XuZjM/D55mTSPoUfutuH2QEqkwekNynSPPuU+muQPhyp5fW2VXWE9P5pnV
	+8ZnTUPihVLKmEkXPIcVFSTJJOS6qeSke9Q93TiXsXl99Wdqg2RiJE5A/18PzLvhiq4OD2lRFdR
	xLZ1NYKzOIu0owlgbXmcaVTEmOpmxXiDo4+NtmPaEnHBBM63BRQ=
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr5285446285a.1.1798735478665;
        Thu, 31 Dec 2026 08:44:38 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42b27csm2813781385a.20.2026.12.31.08.44.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:44:38 -0800 (PST)
Date: Thu, 31 Dec 2026 11:44:36 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: linux-usb@vger.kernel.org
Cc: kayano050408@gmail.com
Subject: [PATCH RFC v2] USB: Gadget: Fix race inherent in the Gadget API
Message-ID: <8ea95778-b9d6-4aeb-84f7-503062c8a823@rowland.harvard.edu>
References: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>

Linux's Gadget API has a nasty race built into it: Queuing a delayed 
response to a SETUP packet can race with reception of a new SETUP 
packet.  Graphically:

	UDC driver			Gadget driver
	----------			-------------
	SETUP packet #1 arrives

	Call gadget driver's ->setup()
					->setup() callback returns 
					    USB_GADGET_DELAYED_STATUS
					...
					Driver prepares its response
					...
	SETUP packet #2 arrives

	Call gadget driver's ->setup()	Call usb_ep_queue() with response
					    to SETUP #1

With concurrent execution of the last two steps, there's no way to 
guarantee that the response to SETUP #1 won't be sent to the host as if 
it were the response to SETUP #2.

It's not possible to fix this race by modifying only the UDC drivers or 
only the gadget drivers.  Both need to be changed.

The fix presented here works as follows.  A UDC driver will assign a
new ID number to each SETUP packet it receives, and a gadget driver
will include this ID when it queues a response to the SETUP.  Then the
UDC driver can immediately discard responses that contain an ID
different from the most recent one (which would prevent the response
in the diagram above from being accepted).

The approach for implementing this involves two steps.  In the first 
step, a new .setup_id field is added to struct usb_request and a new 
->setup_with_id() callback is added to struct usb_gadget_driver().

	An updated UDC driver will invoke the ->setup_with_id() 
	callback if it is present in the gadget driver; otherwise it 
	will invoke ->setup() as before.

	Similarly, an updated gadget driver will have a ->setup() 
	callback that merely calls the ->setup_with_id() routine with 
	an ID number of 0.

	Lastly, an updated UDC driver will check the .setup_id value in 
	each request queued for ep0, and it will reject the request if 
	the gadget driver does have a ->setup_with_id() callback and the 
	ID value is out of date.

In this way we can have a mixture of updated and non-updated drivers on 
both sides.  When all the drivers have been updated, the old ->setup() 
callbacks can be removed and ->setup_with_id() can be renamed to 
->setup().

The same problem occurs with a delayed usb_ep_set_halt() for ep0:
There is no way to tell which SETUP packet the halt is meant for.  The
fix for this problem is a little simpler, needing only one step.  A
new usb_ep0_set_halt() routine is added to the UDC core, which takes a
setup_id along with the usb_ep argument (which must always refer to
ep0).  Also, add a ->set_ep0_halt() is added to usb_ep_ops.

An updated gadget driver will call usb_ep0_set_halt() whenever it
wants to halt ep0.  The core will dispatch this to ->set_ep0_halt() if
the UDC driver supports it, otherwise to ->set_halt().

An initial implementation is shown below.  It is in fact three
separate patches combined together: one updating gadget.h with the new
field members and core routine, one updating dummy-hcd to implement
the new approach, and one updating gadgetfs.  The last two should be
used as guidelines for updating all existing UDC and gadget drivers,
something an LLM ought to be able to carry out fairly easily (although
the composite driver is likely to require human attention).

Warning: As of now, this is completely untested.  I'd like to get some 
review comments (including Sashiko's) and see if any alterations are 
justified before running real tests.

Alan Stern

Not-signed-off-by: Alan Stern <stern@rowland.harvard.edu>

---

v2: Fix some problems pointed out by Sashiko.  (Some of these changes
were not strictly necessary but I included them anyway for the sake of
good form.)

	Add the set_halt modifications.

	In dummy_hcd.c: dummy_queue() takes the spinlock before
	checking dum->driver and tests the ID before modifying _req.

	In dummy_hcd.c: Do dum->ep0_last_id increment earlier and
	add an increment in stop_activity().

	In dummy_hcd.c: dummy_timer() copies dum->ep0_last_id to a
	local variable before dropping the spinlock and calls
	dum->driver->setup_with_id() with the local copy.

	In inode.c: After a failed usb_ep_queue() in ep0_read() it is
	necessary to call clean_req().

	In inode.c: Move assignment of req->setup_id from setup_req()
	to shortly before each usb_ep_queue() call.

Several other problems noted by Sashiko were ignored because they have
been or will be fixed in other patches, or they were already present
in the original code.

Index: usb-devel/include/linux/usb/gadget.h
===================================================================
--- usb-devel.orig/include/linux/usb/gadget.h
+++ usb-devel/include/linux/usb/gadget.h
@@ -42,6 +42,8 @@ struct usb_ep;
  * @sg: a scatterlist for SG-capable controllers.
  * @num_sgs: number of SG entries
  * @num_mapped_sgs: number of SG entries mapped to DMA (internal)
+ * @setup_id: ID number of the SETUP packet to which this request responds
+ *	(ignored for endpoints other than ep0)
  * @length: Length of that data
  * @stream_id: The stream id, when USB3.0 bulk streams are being used
  * @is_last: Indicates if this is the last request of a stream_id before
@@ -109,6 +111,7 @@ struct usb_request {
 	unsigned		num_sgs;
 	unsigned		num_mapped_sgs;
 
+	unsigned		setup_id;
 	unsigned		stream_id:16;
 	unsigned		is_last:1;
 	unsigned		no_interrupt:1;
@@ -152,6 +155,7 @@ struct usb_ep_ops {
 	int (*dequeue) (struct usb_ep *ep, struct usb_request *req);
 
 	int (*set_halt) (struct usb_ep *ep, int value);
+	int (*set_ep0_halt)(struct usb_ep *ep, unsigned int setup_id);
 	int (*set_wedge) (struct usb_ep *ep);
 
 	int (*fifo_status) (struct usb_ep *ep);
@@ -257,6 +261,7 @@ void usb_ep_free_request(struct usb_ep *
 int usb_ep_queue(struct usb_ep *ep, struct usb_request *req, gfp_t gfp_flags);
 int usb_ep_dequeue(struct usb_ep *ep, struct usb_request *req);
 int usb_ep_set_halt(struct usb_ep *ep);
+int usb_ep0_set_halt(struct usb_ep *ep, unsigned int setup_id);
 int usb_ep_clear_halt(struct usb_ep *ep);
 int usb_ep_set_wedge(struct usb_ep *ep);
 int usb_ep_fifo_status(struct usb_ep *ep);
@@ -282,6 +287,8 @@ static inline int usb_ep_dequeue(struct
 { return 0; }
 static inline int usb_ep_set_halt(struct usb_ep *ep)
 { return 0; }
+static inline int usb_ep0_set_halt(struct usb_ep *ep, unsigned int setup_id)
+{ return 0; }
 static inline int usb_ep_clear_halt(struct usb_ep *ep)
 { return 0; }
 static inline int usb_ep_set_wedge(struct usb_ep *ep)
@@ -691,6 +698,8 @@ static inline int usb_gadget_check_confi
  *	management.  The 16 bit members of the setup data are in
  *	USB byte order. Called in_interrupt; this may not sleep.  Driver
  *	queues a response to ep0, or returns negative to stall.
+ * @setup_with_id: Same as @setup but with an extra ID parameter to
+ *	identify the control request's SETUP packet.
  * @disconnect: Invoked after all transfers have been stopped,
  *	when the host is disconnected.  May be called in_interrupt; this
  *	may not sleep.  Some devices can't detect disconnect, so this might
@@ -748,6 +757,11 @@ static inline int usb_gadget_check_confi
  * The UDC driver must wait until such a response is queued before proceeding
  * with the data/status stages of the control transfer.
  *
+ * The setup_with_id() callback is a placeholder, intended to replace setup()
+ * once all gadget drivers support it.  Its additional @id parameter should
+ * be copied to the .setup_id field of the response's usb_request, to indicate
+ * unambiguously which control transfer the usb_request belongs to.
+ *
  * NOTE: Currently, a number of UDC drivers rely on USB_GADGET_DELAYED_STATUS
  * being returned from the setup() callback, which is a bug. See the comment
  * next to USB_GADGET_DELAYED_STATUS for details.
@@ -771,6 +785,9 @@ struct usb_gadget_driver {
 	void			(*unbind)(struct usb_gadget *);
 	int			(*setup)(struct usb_gadget *,
 					const struct usb_ctrlrequest *);
+	int			(*setup_with_id)(struct usb_gadget *,
+					const struct usb_ctrlrequest *,
+					unsigned int id);
 	void			(*disconnect)(struct usb_gadget *);
 	void			(*suspend)(struct usb_gadget *);
 	void			(*resume)(struct usb_gadget *);
Index: usb-devel/drivers/usb/gadget/udc/core.c
===================================================================
--- usb-devel.orig/drivers/usb/gadget/udc/core.c
+++ usb-devel/drivers/usb/gadget/udc/core.c
@@ -345,7 +345,8 @@ EXPORT_SYMBOL_GPL(usb_ep_dequeue);
  * @ep: the non-isochronous endpoint being stalled
  *
  * Use this to stall an endpoint, perhaps as an error report.
- * Except for control endpoints,
+ * (Gadget drivers that support setup_id should use this routine with
+ * endpoint 0 only for non-delayed responses.)  Except for control endpoints,
  * the endpoint stays halted (will not stream any data) until the host
  * clears this feature; drivers may need to empty the endpoint's request
  * queue first, to make sure no inappropriate transfers happen.
@@ -375,6 +376,37 @@ int usb_ep_set_halt(struct usb_ep *ep)
 EXPORT_SYMBOL_GPL(usb_ep_set_halt);
 
 /**
+ * usb_ep0_set_halt - sets the halt feature for endpoint 0.
+ * @ep: must always be the controller's endpoint 0
+ * @setup_id: the ID of the SETUP packet to which the halt responds
+ *
+ * Use this to stall endpoint 0, as an error response to a control transfer.
+ *
+ * This routine may be called in interrupt context.
+ *
+ * Returns zero, or a negative error code.  On success, this call sets
+ * underlying hardware state that blocks data transfers.
+ * The call will fail (returning -EAGAIN) if any
+ * transfer requests are still queued, or if the controller hardware
+ * (usually a FIFO) still holds bytes that the host hasn't collected.
+ * It will fail (returning -EIDRM) if the SETUP packet corresponding to
+ * @setup_id has been superseded by a later SETUP packet.
+ */
+int usb_ep0_set_halt(struct usb_ep *ep, unsigned int setup_id)
+{
+	int ret;
+
+	if (ep->ops->set_ep0_halt)
+		ret = ep->ops->set_ep0_halt(ep, setup_id);
+	else
+		ret = ep->ops->set_halt(ep, 1);
+	trace_usb_ep_set_halt(ep, ret);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(usb_ep0_set_halt);
+
+/**
  * usb_ep_clear_halt - clears endpoint halt, and resets toggle
  * @ep:the bulk or interrupt endpoint being reset
  *
Index: usb-devel/drivers/usb/gadget/udc/dummy_hcd.c
===================================================================
--- usb-devel.orig/drivers/usb/gadget/udc/dummy_hcd.c
+++ usb-devel/drivers/usb/gadget/udc/dummy_hcd.c
@@ -297,6 +297,7 @@ struct dummy {
 	struct dummy_ep			ep[DUMMY_ENDPOINTS];
 	int				address;
 	int				callback_usage;
+	unsigned int			ep0_last_id;
 	struct usb_gadget		gadget;
 	struct usb_gadget_driver	*driver;
 	struct dummy_request		fifo_req;
@@ -401,6 +402,9 @@ static void stop_activity(struct dummy *
 	/* prevent any more requests */
 	dum->address = 0;
 
+	/* Do not accept any more requests for old control transfers */
+	++dum->ep0_last_id;
+
 	/* The timer is left running so that outstanding URBs can fail */
 
 	/* nuke any pending requests first, so driver i/o is quiesced */
@@ -747,6 +751,7 @@ static void fifo_complete(struct usb_ep
 static int dummy_queue(struct usb_ep *_ep, struct usb_request *_req,
 		gfp_t mem_flags)
 {
+	int			rc = 0;
 	struct dummy_ep		*ep;
 	struct dummy_request	*req;
 	struct dummy		*dum;
@@ -763,8 +768,19 @@ static int dummy_queue(struct usb_ep *_e
 
 	dum = ep_to_dummy(ep);
 	dum_hcd = gadget_to_dummy_hcd(&dum->gadget);
-	if (!dum->driver || !is_enabled(dum_hcd))
-		return -ESHUTDOWN;
+
+	spin_lock_irqsave(&dum->lock, flags);
+	if (!dum->driver || !is_enabled(dum_hcd)) {
+		rc = -ESHUTDOWN;
+		goto Done;
+	}
+
+	/* Reject submissions for a superseded control transfer */
+	if (ep == &dum->ep[0] && dum->driver->setup_with_id &&
+			_req->setup_id != dum->ep0_last_id) {
+		rc = -EIDRM;
+		goto Done;
+	}
 
 #if 0
 	dev_dbg(udc_dev(dum), "ep %p queue req %p to %s, len %d buf %p\n",
@@ -772,7 +788,6 @@ static int dummy_queue(struct usb_ep *_e
 #endif
 	_req->status = -EINPROGRESS;
 	_req->actual = 0;
-	spin_lock_irqsave(&dum->lock, flags);
 
 	/* implement an emulated single-request FIFO */
 	if (ep->desc && (ep->desc->bEndpointAddress & USB_DIR_IN) &&
@@ -797,12 +812,13 @@ static int dummy_queue(struct usb_ep *_e
 		--dum->callback_usage;
 	}  else
 		list_add_tail(&req->queue, &ep->queue);
+ Done:
 	spin_unlock_irqrestore(&dum->lock, flags);
 
 	/* real hardware would likely enable transfers here, in case
 	 * it'd been left NAKing.
 	 */
-	return 0;
+	return rc;
 }
 
 static int dummy_dequeue(struct usb_ep *_ep, struct usb_request *_req)
@@ -881,6 +897,33 @@ static int dummy_set_wedge(struct usb_ep
 	return dummy_set_halt_and_wedge(_ep, 1, 1);
 }
 
+static int dummy_set_ep0_halt(struct usb_ep *_ep, unsigned int setup_id)
+{
+	struct dummy_ep		*ep;
+	struct dummy		*dum;
+	unsigned long		flags;
+	int			rc;
+
+	if (!_ep)
+		return -EINVAL;
+	ep = usb_ep_to_dummy_ep(_ep);
+	dum = ep_to_dummy(ep);
+	if (ep != &dum->ep[0])
+		return -EINVAL;
+	if (!dum->driver)
+		return -ESHUTDOWN;
+
+	spin_lock_irqsave(&dum->lock, flags);
+	if (setup_id == dum->ep0_last_id) {
+		rc = 0;
+		ep->halted = 1;
+	} else {
+		rc = -EIDRM;
+	}
+	spin_unlock_irqrestore(&dum->lock, flags);
+	return rc;
+}
+
 static const struct usb_ep_ops dummy_ep_ops = {
 	.enable		= dummy_enable,
 	.disable	= dummy_disable,
@@ -892,6 +935,7 @@ static const struct usb_ep_ops dummy_ep_
 	.dequeue	= dummy_dequeue,
 
 	.set_halt	= dummy_set_halt,
+	.set_ep0_halt	= dummy_set_ep0_halt,
 	.set_wedge	= dummy_set_wedge,
 };
 
@@ -1935,6 +1979,7 @@ restart:
 		if (ep == &dum->ep[0] && urb->error_count) {
 			ep->setup_stage = 1;	/* a new urb */
 			urb->error_count = 0;
+			++dum->ep0_last_id;
 		}
 		if (ep->halted && !ep->setup_stage) {
 			/* NOTE: must not be iso! */
@@ -1949,6 +1994,7 @@ restart:
 		if (ep == &dum->ep[0] && ep->setup_stage) {
 			struct usb_ctrlrequest		setup;
 			int				value;
+			unsigned int			id;
 
 			setup = *(struct usb_ctrlrequest *) urb->setup_packet;
 			/* paranoia, in case of stale queued data */
@@ -1978,10 +2024,16 @@ restart:
 			 * until setup() returns; no reentrancy issues etc.
 			 */
 			if (value > 0) {
+				id = dum->ep0_last_id;
 				++dum->callback_usage;
 				spin_unlock(&dum->lock);
-				value = dum->driver->setup(&dum->gadget,
-						&setup);
+				if (dum->driver->setup_with_id)
+					value = dum->driver->setup_with_id(
+							&dum->gadget,
+							&setup, id);
+				else
+					value = dum->driver->setup(&dum->gadget,
+							&setup);
 				spin_lock(&dum->lock);
 				--dum->callback_usage;
 
Index: usb-devel/drivers/usb/gadget/legacy/inode.c
===================================================================
--- usb-devel.orig/drivers/usb/gadget/legacy/inode.c
+++ usb-devel/drivers/usb/gadget/legacy/inode.c
@@ -140,6 +140,7 @@ struct dev_data {
 					setup_abort : 1,
 					gadget_registered : 1;
 	unsigned			setup_wLength;
+	unsigned			setup_id;
 
 	/* the rest is basically write-once */
 	struct usb_config_descriptor	*config, *hs_config;
@@ -1064,8 +1065,10 @@ ep0_read (struct file *fd, char __user *
 
 		if (dev->setup_in) {		/* stall IN */
 			VDEBUG(dev, "ep0in stall\n");
-			(void) usb_ep_set_halt (dev->gadget->ep0);
-			retval = -EL2HLT;
+			retval = usb_ep0_set_halt(dev->gadget->ep0,
+					dev->setup_id);
+			if (retval == 0)
+				retval = -EL2HLT;
 			dev->state = STATE_DEV_CONNECTED;
 
 		} else if (len == 0) {		/* ack SET_CONFIGURATION etc */
@@ -1073,11 +1076,14 @@ ep0_read (struct file *fd, char __user *
 			struct usb_request	*req = dev->req;
 
 			if ((retval = setup_req (ep, req, 0)) == 0) {
+				req->setup_id = dev->setup_id;
 				++dev->udc_usage;
 				spin_unlock_irq (&dev->lock);
 				retval = usb_ep_queue (ep, req, GFP_KERNEL);
 				spin_lock_irq (&dev->lock);
 				--dev->udc_usage;
+				if (retval < 0)
+					clean_req(ep, req);
 			}
 			dev->state = STATE_DEV_CONNECTED;
 
@@ -1269,6 +1275,7 @@ ep0_write (struct file *fd, const char _
 		if (dev->setup_in) {
 			retval = setup_req (dev->gadget->ep0, dev->req, len);
 			if (retval == 0) {
+				dev->req->setup_id = dev->setup_id;
 				dev->state = STATE_DEV_CONNECTED;
 				++dev->udc_usage;
 				spin_unlock_irq (&dev->lock);
@@ -1294,8 +1301,10 @@ ep0_write (struct file *fd, const char _
 		/* can stall some OUT transfers */
 		} else if (dev->setup_can_stall) {
 			VDEBUG(dev, "ep0out stall\n");
-			(void) usb_ep_set_halt (dev->gadget->ep0);
-			retval = -EL2HLT;
+			retval = usb_ep0_set_halt(dev->gadget->ep0,
+					dev->setup_id);
+			if (retval == 0)
+				retval = -EL2HLT;
 			dev->state = STATE_DEV_CONNECTED;
 		} else {
 			DBG(dev, "bogus ep0out stall!\n");
@@ -1460,8 +1469,8 @@ config_buf (struct dev_data *dev, u8 typ
 	return len;
 }
 
-static int
-gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
+static int gadgetfs_setup_with_id(struct usb_gadget *gadget,
+		const struct usb_ctrlrequest *ctrl, unsigned int id)
 {
 	struct dev_data			*dev = get_gadget_data (gadget);
 	struct usb_request		*req = dev->req;
@@ -1483,6 +1492,7 @@ gadgetfs_setup (struct usb_gadget *gadge
 	}
 
 	spin_lock (&dev->lock);
+	dev->setup_id = id;
 	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
@@ -1625,6 +1635,7 @@ delegate:
 							w_length);
 				if (value < 0)
 					break;
+				req->setup_id = id;
 
 				++dev->udc_usage;
 				spin_unlock (&dev->lock);
@@ -1663,6 +1674,7 @@ delegate:
 	if (value >= 0 && dev->state != STATE_DEV_SETUP) {
 		req->length = value;
 		req->zero = value < w_length;
+		req->setup_id = id;
 
 		++dev->udc_usage;
 		spin_unlock (&dev->lock);
@@ -1682,6 +1694,11 @@ delegate:
 	return value;
 }
 
+static int gadgetfs_setup(struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
+{
+	return gadgetfs_setup_with_id(gadget, ctrl, 0);
+}
+
 static void destroy_ep_files (struct dev_data *dev)
 {
 	DBG (dev, "%s %d\n", __func__, dev->state);
@@ -1879,6 +1896,7 @@ static struct usb_gadget_driver gadgetfs
 	.function	= (char *) driver_desc,
 	.bind		= gadgetfs_bind,
 	.unbind		= gadgetfs_unbind,
+	.setup_with_id	= gadgetfs_setup_with_id,
 	.setup		= gadgetfs_setup,
 	.reset		= gadgetfs_disconnect,
 	.disconnect	= gadgetfs_disconnect,
