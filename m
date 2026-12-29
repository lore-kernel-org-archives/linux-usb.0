Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798515770;
	b=GE79N3ZBhPH/l+8N54VoW7hXitEowIPcu3vOg9BdPFSNJGY2rcDlPThHT2DB120jA+q4
	 jqvgrx+N+D3fx46oMtLdr1PeS5QE5Wgel6JsYF5IaNZOG+dTuuVO7WiEedEBvEjwo3glH
	 WZ+4FTp7ftzqkKeUe1+j1jtOH6nm0Nl4rghz8E0CdISbzpjNDCZexv05BAU5SAnz16FF5
	 Sp/y5RFqd3tOqyotEZv0iSxEBKzywpT7B2C2Myf1UY/sb9asqQgUMr3V7sl9CkY+1Kx9l
	 7VaKGAbvQwb9MsWnVI5OUmtbUKd2ASpKm0sa1tBE4YEuGiVW80gUVCL8/ac7j9I/Caw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798515770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=cDOVZ7WiANS7cD/YsGZaDdim3oYlWljDKEWsyWGpFRg=;
	b=QZsArKtaiYVHoNTnQxz4n4f+kdmgu1t2f0rLbV1Uc+QW43cjZeYwzSh5TusNU31Ks1hg
	 TQunR7YfN6iPED94jfYRJvlcghOwuyZFdRS3w6SdgIuZwwm3f6WDfT0WrfkuJRyEk+R2a
	 lfF1gAc3pjG9B1mEbZSM4pEuJetnNddw8dp06SFAhNTOKR+q/bRkBr1/+wxJwN0qrMWvy
	 CpSAJOGCKu0f6FpfwP4u8S01Wegl29PFZI+Mw1x9uSr/Ohrkn7dYbuNToBND6TiEqacOe
	 vnp4Q68mQCH8skq8SaOhD0sMaKlJlTA4FTRTVmBDCgBaUt+bI1AxzXzPkKpwNMQaReA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JIIkp4b2;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515FC606A685
	for <linux-usb@vger.kernel.org>; Tue, 29 Dec 2026 03:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 515FC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JIIkp4b2
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-92661384fa1so39207616d6.0
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 19:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798515769; x=1799120569; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cDOVZ7WiANS7cD/YsGZaDdim3oYlWljDKEWsyWGpFRg=;
        b=JIIkp4b2gkUWoT0fckgKCmEBstA+SL3ozKR1t/PW/MXAvJj4vBBAJDaxnFXTxfZECb
         YkDmjmB0rFduQBy5pY6DFCR9UKZCPy0YGTa7Hd9g4Z8ciJJCd1YpGBHJuko1BueRGt61
         3RrPNe75aDubzdHsXxwBBIOCEk2k4Q9DCy5zE8GEdsObY2moGoRjR0qfl+oQFiM+FxBT
         ZF3PAeFA5MTSCJmfrZWjcwp7yKTQU/JXAk6jsJnRdpNDwNRPmQjk+FL4NcZ5FfjanEKh
         LnKpZC7a0kTfH/uyNAfXZ3oJ8yckAAJZ6uGUMzEyftad1CUzF4qDyBGWJ3Pa04hmnx/6
         ZJ9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798515769; x=1799120569;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cDOVZ7WiANS7cD/YsGZaDdim3oYlWljDKEWsyWGpFRg=;
        b=j7X/zRw5KrSSuGwaEx6zQ4pODMC2VnB5Gwrq6cPFIyrck7YLg+wAIfd/Q+XcSna658
         IZnsfFrTBVLYHMtut13Xx1AhnAuiZw5cexIleee+uhsT1jtUVBvP9U8Szkevl4YYkCV6
         rfH2mermdXgLco5+sOpzm1FEFAWjMCQU7iFMFZIrwBeyygX6OpQ+FDsZuMCrj+nDaFOS
         nrZJRqoT1IimihEYe3Zd4jG4NUh+FXLvzINpWe+u/PAQ/9Io7fqWuiPqxkJm9CCyhom0
         LgxxNvRhhoHnzTKPyhqgJWMruAhQfQ4tbJWo9pSYlMf2fXjyK7bmZ9Rs5oGJuzPRkctQ
         p7rQ==
X-Gm-Message-State: AB4q+uFkRwaepYbi8NHg8J+ZKOsC+N/UTW8FyofljuQBqcQLrcVn0TA1
	+NIz8jiMTE35K++2GCHULAdGjeyp+p1bsD8URL7Lk3rnBfQnsYgtkhx8ms87OYd4ytoD9+mPfKm
	hnP2f9A==
X-Gm-Gg: AZFdTZcKZISkL/JwUFUKc/BASfOjuqRQP7b0xk2Zofy00IjiX5XPLU1+EDN6IoWzN9S
	ziIpvMLZBy7l/2ZlpBsubSi3wGOyieKP22M690fVzeGXnDp8c3zEubPCQ4fRuKodxYx5YG/vn6q
	IJycsY/M6JlCEUNhsY2G3AGRoOeAE3f6mDoKsHCs62ugKFmLzigRMPY+HjPlMfsgxGe9Ij+6+Eu
	k7lTjeNJCb0BkWINuaVtoEorexwwX9L3tUoudBnrZ+91pvI8sEohj/q9fGDhvrEE/seSZxyJPnQ
	nx5x2NZFCLMK0TgenLQeWRvASXOMZbYFc7+YFTVcpqCVyMzWbFMK/ZOjsSuKVj1UOD3HscdJGlc
	lFp2LSFAtm4L2/EN8gFVHaYk/pqooABDBPokuUNA/ODVuX8JcKAlhWVDiaGn9sLpl0cN4QqUIH1
	JlsYL8djssppMHI2XdNLVB7Kf2Hn+3J+CMCYIC6sw+1Hbah1nhA+dkHp7o6RydO2l8WPqrOF9za
	g7Fbe4aONxj5albpnY50lbpYJpS+biXfWCnhGtqXPgko8VuS0VwiRQuPDeyhHK/tp+lUCkmAZlq
	UxExEWIDXxLtFiVclyuI2D6HFkwBw99dgHTVJqSn/lrHKEqWSzc=
X-Received: by 2002:a05:6214:2529:b0:924:7dc2:9f95 with SMTP id 6a1803df08f44-9249cffe9a3mr411514206d6.7.1798515769148;
        Mon, 28 Dec 2026 19:42:49 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92685826534sm38846456d6.36.2026.12.28.19.42.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:42:48 -0800 (PST)
Date: Mon, 28 Dec 2026 22:42:46 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: linux-usb@vger.kernel.org
Cc: kayano050408@gmail.com
Subject: [PATCH RFC] USB: Gadget: Fix race inherent in the Gadget API
Message-ID: <c7390760-1bf9-4592-8f56-9ca1a6608c46@rowland.harvard.edu>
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

Linux's Gadget API has a nasty race built into it: queuing a delayed 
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

There's no way to fix this race by modifying only the UDC drivers or 
only the gadget drivers.  Both need to be changed.

The fix shown here works as follows.  A UDC driver will assign a new ID 
number to each SETUP packet it receives, and a gadget driver will 
include this ID when it queues a response to the SETUP.  Then the UDC 
driver can immediately discard responses that contain an earlier ID than 
the most recent one (which would prevent the response in the diagram 
above from being accepted).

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

A initial implementation is shown below.  It is in fact three separate 
patches combined together: one updating gadget.h with the new field 
members, one updating dummy-hcd to implement the new approach, and one 
updating gadgetfs.  The last two should be used as guidelines for 
updating all existing UDC and gadget drivers, something an LLM ought to 
be able to carry out fairly easily (although the composite driver is 
likely to require human attention).

Warning: As of now, this is completely untested.  I'd like to get some 
review comments (including Sashiko's) and see if any alterations are 
justified before running real tests.

Alan Stern

Not-signed-off-by: Alan Stern <stern@rowland.harvard.edu>

---

Index: usb-devel/include/linux/usb/gadget.h
===================================================================
--- usb-devel.orig/include/linux/usb/gadget.h
+++ usb-devel/include/linux/usb/gadget.h
@@ -42,6 +42,7 @@ struct usb_ep;
  * @sg: a scatterlist for SG-capable controllers.
  * @num_sgs: number of SG entries
  * @num_mapped_sgs: number of SG entries mapped to DMA (internal)
+ * @setup_id: ID number of the setup packet to which this request responds
  * @length: Length of that data
  * @stream_id: The stream id, when USB3.0 bulk streams are being used
  * @is_last: Indicates if this is the last request of a stream_id before
@@ -109,6 +110,7 @@ struct usb_request {
 	unsigned		num_sgs;
 	unsigned		num_mapped_sgs;
 
+	unsigned		setup_id;
 	unsigned		stream_id:16;
 	unsigned		is_last:1;
 	unsigned		no_interrupt:1;
@@ -691,6 +693,8 @@ static inline int usb_gadget_check_confi
  *	management.  The 16 bit members of the setup data are in
  *	USB byte order. Called in_interrupt; this may not sleep.  Driver
  *	queues a response to ep0, or returns negative to stall.
+ * @setup_with_id: Same as @setup but with an extra ID parameter to
+ *	identify the control request's SETUP packet.
  * @disconnect: Invoked after all transfers have been stopped,
  *	when the host is disconnected.  May be called in_interrupt; this
  *	may not sleep.  Some devices can't detect disconnect, so this might
@@ -748,6 +752,12 @@ static inline int usb_gadget_check_confi
  * The UDC driver must wait until such a response is queued before proceeding
  * with the data/status stages of the control transfer.
  *
+ * The setup_with_id() callback is a placeholder, intended to replace setup()
+ * once all gadget drivers support it.  Its additional @id parameter should
+ * be copied to the .setup_id field of the response's usb_request, to indicate
+ * unambiguously which control transfer the usb_request belongs to.  (In the
+ * response to a setup() callback, the setup_id field value does not matter.)
+ *
  * NOTE: Currently, a number of UDC drivers rely on USB_GADGET_DELAYED_STATUS
  * being returned from the setup() callback, which is a bug. See the comment
  * next to USB_GADGET_DELAYED_STATUS for details.
@@ -771,6 +781,9 @@ struct usb_gadget_driver {
 	void			(*unbind)(struct usb_gadget *);
 	int			(*setup)(struct usb_gadget *,
 					const struct usb_ctrlrequest *);
+	int			(*setup_with_id)(struct usb_gadget *,
+					const struct usb_ctrlrequest *,
+					unsigned int id);
 	void			(*disconnect)(struct usb_gadget *);
 	void			(*suspend)(struct usb_gadget *);
 	void			(*resume)(struct usb_gadget *);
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
@@ -774,6 +775,13 @@ static int dummy_queue(struct usb_ep *_e
 	_req->actual = 0;
 	spin_lock_irqsave(&dum->lock, flags);
 
+	/* Reject submissions for a superseded control transfer */
+	if (ep == &dum->ep[0] && dum->driver->setup_with_id &&
+			_req->setup_id != dum->ep0_last_id) {
+		spin_unlock_irqrestore(&dum->lock, flags);
+		return -EIDRM;
+	}
+
 	/* implement an emulated single-request FIFO */
 	if (ep->desc && (ep->desc->bEndpointAddress & USB_DIR_IN) &&
 			!dum->fifo_req_busy &&
@@ -1962,6 +1970,7 @@ restart:
 				ep->already_seen = 0;
 				goto restart;
 			}
+			++dum->ep0_last_id;
 
 			/* gadget driver never sees set_address or operations
 			 * on standard feature flags.  some hardware doesn't
@@ -1980,8 +1989,14 @@ restart:
 			if (value > 0) {
 				++dum->callback_usage;
 				spin_unlock(&dum->lock);
-				value = dum->driver->setup(&dum->gadget,
-						&setup);
+				if (dum->driver->setup_with_id)
+					value = dum->driver->setup_with_id(
+							&dum->gadget,
+							&setup,
+							dum->ep0_last_id);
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
@@ -1036,6 +1037,7 @@ static int setup_req (struct usb_ep *ep,
 	req->complete = ep0_complete;
 	req->length = len;
 	req->zero = 0;
+	req->setup_id = dev->setup_id;
 	return 0;
 }
 
@@ -1460,8 +1462,8 @@ config_buf (struct dev_data *dev, u8 typ
 	return len;
 }
 
-static int
-gadgetfs_setup (struct usb_gadget *gadget, const struct usb_ctrlrequest *ctrl)
+static int gadgetfs_setup_with_id(struct usb_gadget *gadget,
+		const struct usb_ctrlrequest *ctrl, unsigned int id)
 {
 	struct dev_data			*dev = get_gadget_data (gadget);
 	struct usb_request		*req = dev->req;
@@ -1483,6 +1485,7 @@ gadgetfs_setup (struct usb_gadget *gadge
 	}
 
 	spin_lock (&dev->lock);
+	dev->setup_id = id;
 	dev->setup_abort = 0;
 	if (dev->state == STATE_DEV_UNCONNECTED) {
 		if (gadget_is_dualspeed(gadget)
@@ -1663,6 +1666,7 @@ delegate:
 	if (value >= 0 && dev->state != STATE_DEV_SETUP) {
 		req->length = value;
 		req->zero = value < w_length;
+		req->setup_id = dev->setup_id;
 
 		++dev->udc_usage;
 		spin_unlock (&dev->lock);
@@ -1682,6 +1686,11 @@ delegate:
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
@@ -1879,6 +1888,7 @@ static struct usb_gadget_driver gadgetfs
 	.function	= (char *) driver_desc,
 	.bind		= gadgetfs_bind,
 	.unbind		= gadgetfs_unbind,
+	.setup_with_id	= gadgetfs_setup_with_id,
 	.setup		= gadgetfs_setup,
 	.reset		= gadgetfs_disconnect,
 	.disconnect	= gadgetfs_disconnect,
