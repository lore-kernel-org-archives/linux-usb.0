Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013936;
	b=RmQpLVzJdkducaM6YBawrDrXCuB14LHVzh36OaSNML3prkmAByyya6M/eS7vI9mRt0mT
	 vAxFkxKFOKSmvZ/EyqhHCfFhusUIMNsNLIb6+CiE5CWTiaRk3ZkCikV9Za6vF9uHZr3Gp
	 sSWx5EJjYWefwVgqsymBqXB4rlGx+Ha91wHhNG4sYBr3g5A8tLomPQa9LG/uCEHC1Xzah
	 fEQPZmJcVBDdtVJ6ZUiMHVytS9g8cqnOTKosSih2uSSbG0V+KWh1y0cBmvU6Q5/byGzYC
	 AB+/TFZqBEQbrhQVjWKNznadUTIN8jt9muSX040af5W6GupypeBs91AbqOGFdqwDaZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013936;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
	b=Cdresi5ToQ3NNnCmM8r+B5vZ/oFXD6c/fYZV3Zf7Z2GJXlft3REVvy5Ol1SBsTOB4BNr
	 V4SUbA+1f9DQOHIvxxxShH24zD18txp3uIO6gOTaMgLZ+vnJoVF0fBMKyU5z14cerqod+
	 ZRp8+QtpDSVFm9J2qYR9qGvP1mxcJo1YCGVCT57sbpw6iLksbyL0hnU5ji+ORL/PwkipD
	 2HUaQORFwrN5TwcaOAL2ODkL9qfw+aIEp3ZalbUETOzClACn998lmzYN8Xlq/8mg9+S3g
	 orcUy8CZG4xDdg3cdgSZVuSzx5o0NJddZ/qoLmPet0INudRNCh3VDXHnd9fEfPHjvxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K/9iEpLh";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE4B606A31A
	for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 08:18:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K/9iEpLh
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33fb4680717so3918786eec.1
        for <linux-usb@vger.kernel.org>; Wed, 23 Dec 2026 00:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013935; x=1798618735; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
        b=K/9iEpLhWocbnnl+DM5g9MgFve+yMXswiAunXTyu+uDd0qrkZQrXYVxTAolBqkKJR7
         6HIg6hWiBOnMf/HOf61qdLW72K3o5+3QEhJW56GQmVHxfAXIL57HWA9tNqbWaroezmnu
         0vtQr7ATHzGgX5MXWCFhh/MwBBoecbO5zxGXAtPHFcp6uGs65zPV5DozlybVC2H0+3IL
         +XH3oJ+boHM4l3LBz7v5dcojnJCU9NK6OY3gfL3+r+t21hmHsY2U3u9sskGcYpya3mY3
         s64pUfBkACuxcrVEYoZGueI1OyfXUNQhkDASL6fZ7OFNhXTYp4zjFJLx4R5KH3zFj2tY
         OAgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013935; x=1798618735;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S3GFe7/IMIS3A2Y724BDqvVjOvqulRn6sO1g4m9g8Qk=;
        b=1pNQVthlLpr2ru3nyMEJNnPxNWzo+vMpYtjIO2MFSE4jrwqgj38Y7klC1UFZsEiMUa
         dJ0A8q+aoxaPT/IeyZuVpuxN4e61vVRHlG9OfTFEckxjs5M1Wxw5UUVklaQSmlnk1zVr
         ANP3mpEd+HW0nftVtaHcp4fyGAyrDnHZvzU77zGywMOQhGTkTFoExXQyCgnJw7HhOo0v
         BKAMIlcKY3rmTGuGNVtl1/Sl/4RbblhvC7TDX4o4mwCzHdpJheIHzei4ZU/dg3YfgN+i
         q6dSf49kUuNdmYuM93zqK3J8CRohSIuunMN3mbrSNc2Npnqj815eFZl7TFf/ZTekvwj2
         Jo3w==
X-Gm-Message-State: AB4q+uETuTvJow5gxTGVSJm9pCjiBMgnjPdCeMDRLL9JNKaD2rT07+bw
	kiKiKx3RUeli3KLpvIAQwt5HoXPGkRx7hh3CBZgLmd4qNytK+jhAtsQb
X-Gm-Gg: AZFdTZdUwRE8GIVwyFXMuSMI7aUMYfSXuml3BczmNRp6aN/BMzJQ8fATlwWYsEDL6bo
	XCrgDjLK5KtTGsHijAsF1W6zS+dB/7WUirXdQSGVZmACjQhWN72VQp4tM6nahOR2dJbxbRXx8xH
	cdl0gIA/6zYMuDnBmBrMEE8N4BSH4yGJLXoesWL1FGcrms0PlQyPwplpw67FM98ObAHP8mv4zZZ
	5lfeYqFhHEtt4o1pwneG6J5rZnGb8PhItAjkkfRjHN9WkIfrHzk7U3s9Tw2BcueM3bVifEKO7Qr
	IXB4UU6XNfugZ3+LR/fVmH5MwICm1WvKYMzfFsq2ldVf0wQgOoevliXr5m6lNNdeuKEB2snldnB
	2sWaJoxXe/D5y5sQxMFzkHv7xCUo2b6dYpw0iRAehBi5Jc5XRVbh/Rl5bLhEI7ydeR0G8xusAZ4
	PS6llHuH0db4X5olBNQnaVQxTZGDuj3GS0nwpHmCpEQCuA9TVNeChxg9fY7ZKDyEfZSZH9E4nMW
	aXzrXHAFJmhNEpbn3zZnGC4y85n2MEaUwScPmaVTV/K3PkH6G1ae3ySIScqseCkc6ndl92gh4Zs
	epT2kUM/DxEcUsg4TquWP90OnuFVsQyEMuAisFks4VxoKd5zoJj7VeLGOguy15ltfiy9/2NhKi0
	G9I7c89I=
X-Received: by 2002:a05:7300:df02:b0:387:48ee:d9e with SMTP id 5a478bee46e88-38b278cfc00mr6330407eec.6.1798013934855;
        Wed, 23 Dec 2026 00:18:54 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm40338914eec.10.2026.12.23.00.18.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:18:54 -0800 (PST)
Subject: [PATCH] usb: cdns3: fix the wrong mult value for HS isoc or intr
From: Alex Guo <alexguo1023@gmail.com>
To: Peter Chen <peter.chen@kernel.org>, Pawel Laszczak <pawell@cadence.com>,
 Roger Quadros <rogerq@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:18:50 +0000
Message-ID: <179801393049.3166790.11491250095247763023@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

cdns3_gadget_match_ep() takes the mult of a high-bandwidth endpoint from
USB_EP_MAXP_MULT(usb_endpoint_maxp(desc)). usb_endpoint_maxp() only
returns bits 10:0 of wMaxPacketSize, so bits 12:11 are already masked
off and priv_ep->mult is always 0 unless a SuperSpeed companion
descriptor is passed.

This happens when a function autoconfigures with a high-speed
descriptor, e.g. f_uvc on a controller limited to high-speed with the
"maximum-speed" property: priv_ep->mult stays 0, so cdns3_ep_config()
programs EP_CFG_MULT(0) and reserves on-chip buffering for one packet
only, and cdns3_gadget_check_config() underestimates the memory needed.
Only one packet per microframe is then sent, and the remaining
isochronous data is lost.

Use usb_endpoint_maxp_mult() instead, as done in commit e9ab75f26eb9
("usb: cdnsp: fix the wrong mult value for HS isoc or intr").

Fixes: 92f02efa1d86 ("usb: cdns3: fix iso transfer error when mult is not zero")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
      e9ab75f26eb9 usb: cdnsp: fix the wrong mult value for HS isoc or intr
        - same driver family, same masked usb_endpoint_maxp() use.
      eeb0cfb6b2b6 usb: gadget: tegra-xudc: fix the wrong mult value for HS isoc or intr
        - same bug in another UDC.
    
    Note:
      This only fixes the mult taken from the descriptor given at
      autoconfig time. Two related points are left alone because they need
      a decision by someone who knows the controller:
      - cdns3_ep_config() still programs MAXPKTSIZE with a per-speed literal
        (1024 for HS isoc, :2132-2138) instead of the descriptor's maxp;
        with f_uvc the HS maxp is 1024 when mult > 1 only for
        streaming_maxpacket 2048/3072.
      - Functions that autoconfigure with FS descriptors and fill in HS/SS
        descriptors later (e.g. f_sourcesink with isoc_mult) still get
        mult 0, since mult is not recomputed in cdns3_gadget_ep_enable().
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/cdns3/cdns3-gadget.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/cdns3/cdns3-gadget.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index 380c4fde8298..df966be2bbbb 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2291,7 +2291,7 @@ usb_ep *cdns3_gadget_match_ep(struct usb_gadget *gadget,
 	priv_ep->flags |= EP_CLAIMED;
 	priv_ep->interval = desc->bInterval ? BIT(desc->bInterval - 1) : 0;
 	priv_ep->wMaxPacketSize =  usb_endpoint_maxp(desc);
-	priv_ep->mult = USB_EP_MAXP_MULT(priv_ep->wMaxPacketSize);
+	priv_ep->mult = usb_endpoint_maxp_mult(desc) - 1;
 	priv_ep->wMaxPacketSize &= USB_ENDPOINT_MAXP_MASK;
 	if (priv_ep->type == USB_ENDPOINT_XFER_ISOC && comp_desc) {
 		priv_ep->mult =  USB_SS_MULT(comp_desc->bmAttributes) - 1;
-- 
2.43.0

