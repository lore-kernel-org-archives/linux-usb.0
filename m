Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797159234;
	b=lWirYzO7fFEA+bQQGZuMRd8LfxVHIhSdj+KA37NhsdVGT5kDPut81ifOYlhMn9xfbUJ0
	 Ac2xjluBYeLWVL6umgFIKUqnhzZgsJmBbjzGlCgiN8Xuz+ViEY6LjR0it11KtPF/Y67QR
	 V66dGv+Cuz1POf7AeEef9lyIIj+4Pal/cTVZDEWjC/HqYpXXW5x9QH9nH9xIEPZkleHJV
	 jIRJinZ0nNJ2m7mWh75AvIcjNDg62v/287ddWkakketcpjnrHveyRGoicgCtTZVToPY4G
	 EUJEBknJ60/3rSJKYJ1opPIFWxnpZMlagYYxM8WwBKSIkyBUr+ueJ6D/TosdZuq0kkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797159234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
	b=TRpNMxu7Q3VzQBVkC2k3V24OnrfFVZo1m8Z64P4KBm0FI4WC6ChSuzM7NLxvlzLgpxCS
	 ycEjmRu+xX+feR/ksaGLqySHV4DBjOn8LmpyoacPEhjbcnndVs3vme64Je0lW1/fon61b
	 XHoTFTEkVWN281hJhAijuSsP8l4s8lsoZ3TE9IDCe0gH7RNk7S0V/cwWQiAANJPykYh4y
	 MjPAfqed4QyiHd+G0ZjmliBgQ4ILgnS8xesiTv3esCSI9Aqt4e2kk9ZGtH8K7RJc9sWZU
	 VRUbkI/1GawM0jXR8ZqJBFseVp+RBIKQcVVKyQJ2i6XeyQz7ur6sxNtMp4erhxOQGuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+jCGV7u;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B4CF606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 10:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B4CF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+jCGV7u
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38747f42472so3670199eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 02:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797159233; x=1797764033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
        b=e+jCGV7uKN0WdMjMjPlB3mR3zJxjj2v3mwesw0EFjXB+CzrQpr/pVvx7/C5TUlWDvJ
         hvMNmipHR+gzbnGhACHTpKc+EvXc/51xVCATw4qvl2nDsUVhVRe2RXOP/G1zQ84MJEBO
         NYlFTYPMcXQEDZgsbzWdqPq+Q9LchByMvdZXVuJfty9jqWc0Zba5vDJJRzwRKxcqicVP
         7K+D9rXpLjpbLYd3E6tppWOWPST8412od6CMpZdL/6/Qhtyw0/DrUoH+kOTCcDV20TVl
         AAJS6KLITD07lD4jRLUqQMdik07sCzK70YNEq7YjkjxJY0cDmOG1kN33sMDbK6vAXiqx
         2QzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797159233; x=1797764033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zlcc51tO774ZZudO0o55OcljcWAWuBHUOnwwm/JZQ7w=;
        b=S1886VsDsShI+3PfDJuIwz55PwCl1VbHKBHWwAo6z+ChtSbwhLHRw/WjbreWbBXzZj
         sxJ0R54z0Zgtjd2zQYI8RsSIuGS84qGJ7K3VE7C1BqY7BEpw1SfY+fZI76pV6QylU9q8
         xVjkihYe4qAhQ9tBym9YjuS+qkHav1VK0RWotZxHz0SXLaOe0lKsFnM2n1k4xS/R8KRO
         8F7R+FMaeuDwz+6h5qWeBtMqZBdse/XjKTK5HAATLWsJZvaXP5w1c6nGI+SUGQco6urO
         5N0Vf/encyw3NVj2KluOGE7C3+j1KXlBpejCIdc2JihpuF4y2m0mRU9oayl+Ehi8UddK
         SnPA==
X-Gm-Message-State: AB4q+uGrboWcHl5iXDIpp4NLejeT296OZVcvPdH9bpsx9qCtbjVWVDTT
	V/mUm10X8vfy5TVSqdqIu4q7U72Iy4cwZz5yohHD5P976sQR+K7X6s6T
X-Gm-Gg: AZFdTZf+zFvlWZhdl33n4INK4yzksshgk96pMuhP+0SyRONy+qKoPODkpjbH/mN3If8
	m01o4YjpGw/zcc0L1fS7Q/FPoE70VdX3jIJCyK43DdOzgOeDfZ6CJM7pG0Ww4oCE8arJzbaEMhE
	PHB2BR0JfP9SH08v63pfD7hBf8sRjy9lwdfq0wNDgzi2I91YGmfVlC4C3a/BCYuODwb/30r48Tt
	v63NchPuP+jdXz2BimnOXMNG85I2bL+zHutv6MK90AzB1Q64wSp5z6wBkoD6BU1+3CMH+5wfU+D
	B75Bm1u6/G8QwIaA5XzcZU0RPv3cezK1UhfXvFTdgwVtMp36Er8jMB8cAlmfIhogvYFt1rc48gW
	rlCVThU/J8VspEhianVVTV+bqFlCs8zVpiocgyCNJmdzVJAPpId4gPvdro7PkcWNn54SCZWtvXN
	MNeeWXIM1abwOkBqX6mIpv2rGILV9sSw+uaPOK0zdeelnGv8+fPV+DbIiWmhrGTlWDwMJolNl99
	SqoKkEdIO3FoycCfgf144s7rYnBlphdNcUprmzwF+0c5kao7ZObYt9LuUpiy4lqpu0JSxRcvdu2
	EfvNSmEGiyRAVwK09Xd+v4Lh7PaPc6pMe6fXLyHvzw==
X-Received: by 2002:a05:7301:9f11:b0:369:1401:c5c2 with SMTP id 5a478bee46e88-389fc968239mr3472654eec.26.1797159233096;
        Sun, 13 Dec 2026 02:53:53 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm28673740eec.6.2026.12.13.02.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:53:52 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	nkapron@google.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_hid: free a pending SET_REPORT buffer on bind
Date: Sun, 13 Dec 2026 10:53:28 +0000
Message-ID: <20261213105328.239092-1-vineet789thakran@gmail.com>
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

When the function has no OUT endpoint, hidg_ssreport_complete() keeps
the data of a SET_REPORT request from the host in set_report_buf until
userspace reads it. hidg_bind() sets set_report_buf to NULL. A function
created through configfs is bound again on the same struct f_hidg after
the gadget is unbound and bound to a UDC again, so a report that was not
read before the unbind is leaked at the next bind.

Free the buffer instead of only dropping the pointer. Take read_spinlock
while doing so, because a reader that still has the old hidg device
open can take the buffer at the same time.

Fixes: d7428bc26fc7 ("usb: gadget: f_hid: optional SETUP/SET_REPORT mode")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64, kmemleak) with dummy_hcd and a host-side
    hidraw write (SET_REPORT over ep0, no_out_endpoint=1), unbinding and
    binding the UDC five times without reading /dev/hidg0: kmemleak reports
    the buffer allocated in hidg_ssreport_complete() before this patch and
    nothing with it.

 drivers/usb/gadget/function/f_hid.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_hid.c b/drivers/usb/gadget/function/f_hid.c
index 8f8247ac69e9..efc2e024b3fb 100644
--- a/drivers/usb/gadget/function/f_hid.c
+++ b/drivers/usb/gadget/function/f_hid.c
@@ -1170,6 +1170,7 @@ static int hidg_bind(struct usb_configuration *c, struct usb_function *f)
 	struct usb_ep		*ep;
 	struct f_hidg		*hidg = func_to_hidg(f);
 	struct usb_string	*us;
+	unsigned long		flags;
 	int			status;
 
 	hidg->get_req = usb_ep_alloc_request(c->cdev->gadget->ep0, GFP_ATOMIC);
@@ -1221,7 +1222,10 @@ static int hidg_bind(struct usb_configuration *c, struct usb_function *f)
 	}
 
 	/* used only if use_out_ep == 1 */
+	spin_lock_irqsave(&hidg->read_spinlock, flags);
+	kfree(hidg->set_report_buf);
 	hidg->set_report_buf = NULL;
+	spin_unlock_irqrestore(&hidg->read_spinlock, flags);
 
 	/* set descriptor dynamic values */
 	hidg_interface_desc.bInterfaceSubClass = hidg->bInterfaceSubClass;

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

