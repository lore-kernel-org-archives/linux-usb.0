Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658311;
	b=eby4H5txokz9eyA1pHmCdMaUYVvUS32sxReNWtkGmerLknChonU9VsnDibzrhYx3cCeb
	 NAL1tFyn56UlCQtJ9u2+R7xawsB3XoQxEDY6CWC6R57vAAM/P+6H3q3DarInsNb4NwnS5
	 WuP0jCNu5CMIILYvZguBRIv1P6hUJ6IzAfX3prMBVSqH8uZqOL02rpR7apQYWPTKnOU3l
	 1EmjSVHfaMCSwm27SIxURKwF4n9np62+NYPUq/e2LDu/IycZ3uyQ2E6kmIJ9nOpLDaHwj
	 Srliaj80xhqUvqj8/hRwxynE/AKM9v2sHzA8zem2MJAN8CgTIED88bwKe6z+qAw10vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
	b=A+OBiJPXRSUm55T3+iF0W81o2lWzyvYokECbLlhIeUkkDZ4JrDe0OgerFYcja+wuX9TA
	 LXXckLhB8yODcgo9bgYAxUuxMMm1K1f2Z6xsKHthl29VTECkzppXkFXEEv7XV/L3/+3t1
	 dHSCu0g1fAGUe9nABryS6qnKY7miUt/wQ2DYiqNhXpHHKWFgLPLnDwjEaX6u9JU8eW8r4
	 ddYHPndYQ3S00Dc8nxn17HviWwv/Xb73D4657tDk07sya7/SyY/Hlk3kdavv60glL4Fz3
	 167/3OPJgzsZdl2dFZtvG09Myrc8p3LUV80cR465dEsnK5fkJ0GwA5Stg43cox4o+8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnwalpqm;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D6606A31D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnwalpqm
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1878756a91.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 07:45:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658311; x=1797263111; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=QnwalpqmlbOsnvDTp9gM1z68d1X8vHGbG7a0xao7Udp+KaJ2vx60RJn7mrpux466uw
         E9or64Pbj1dNVY9QIno92YWaOFkMIsqTdn8CkqcnpbfGuyGI6Ftczqc+xq0chqVvspYn
         gjYwduEIwJQFg2G7amwz/LNPCIveYcMG1+8J3tNVr9JZzM/3vC1qsh5cu343BZnuoMwt
         oEKWHeL26HDCPwCl/mBrx+Eir0Mm9oI7F2x6hATXhEXVYrBSoOgWN9bzv/c1efboVp3w
         0zGy4WPtu7yQc6GLLd/sozN96pjBLsW07jn4B+d2KWU+2fHl52lW69ZiAJEMx1QAbtQl
         dvoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658311; x=1797263111;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7/SOPGYu9AsjRV0gNEhMqtLmgNe/QOugLjWPTyGyCC8=;
        b=RiOJWxC+e2XEXmzIPvJqBE2/XW7HNf4fIRLbWhkwLFZPPUWGm9OOooEPfMMEYmmpVM
         Qo+fwKZsnQS1nPFIerBb0qunEypiEoz//5pynfmAS4HtqQIOIx2XU2T3pGwjl6wYP0Z1
         2hNJEHH7BKb7QwZDvRC+a3TASVFAdJu5ZrUHJc2hOC1DEXs8nmwcPx+GOpZGupe7lj51
         Daq1CQorpJr459O+8/EFJNzpPzkMk6raeH2UGWBSnrnwf4r6k9NmmyW3WDInBtip/bM3
         68xMDxaw2/CmIWyVK5sXDGeFQvIvAlNJzYwaGWsWn4onjX68Jm/H2rvYP8VWYDxkHpfw
         ZlUg==
X-Gm-Message-State: AB4q+uHmAB7bdMwR0yZggd0gYb+9H+rcufO7vIA9DI+V/Sws7uqTSFRq
	AcfeXX+aquBZo8D0tnmzHyAxBSmyN5QF7ZkAsQXwGGJ8vUcdCCSjG5Hm
X-Gm-Gg: AZFdTZfyO0sKuX2gT9jme+m1+Mlp1eY9yFVSPqMUJDtTgEK4AG6PT+wr2q5su0U6aqc
	jOWKvVhGCFq2lQNmEQkWHyRN1uHA1NnC1PBo//4ZEKNFLixgGeh2iLcClc24dFrZADBt3tGkjEg
	TM0dM0K0UvwrZKANq2x3X/s3Xea9v+VZd0xkHx6v8wf7avp01FOzFgQP9MmNiCDxcq/hQKeDywA
	GUL+kMi3KOkE09DY6cIp9TaXg/qW/xa+uLOlB3TneS6P9MOJG6w2a457clO1UE1hBoaTX5pyQkI
	wrZyjIG52u9czlj8sT9zy1uH1gNiYBg8AUIzL7ZGTml/wlrYSV5Uej5QVvCAHUlokczEyGl171P
	S9d5QEoIR6kv6Hl0zTYMY+Tcd/tPDKbZuXGrYjAYFwUbTLWGKuhPpLJhovf/yM5bgjF+AtBjnrO
	et2NgpKxxnIiklYv6b3JPdm9BFP1lwWi52lo/GiAIE6XWNp1z9s6U9SZqxSKFh9Eo3kcEZyv3QC
	VbKQyv9Vd1CTknIcO8po8Wtn17218+CebavUrfjGV0o1TanGntTxx84sjm4cyyV5sVWoynOB7Yo
	IAXJ3fuXlfjysvz3FlJComPkZDcq4fal9RyJkwS+
X-Received: by 2002:a17:90b:4a04:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b5e06f12b6mr10915156a91.62.1796658310492;
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15bc2sm17409452a91.3.2026.12.07.07.45.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:45:10 -0800 (PST)
Subject: [PATCH] USB: gadget: fsl-udc: allow high-bandwidth isoc requests up
 to mult packets
From: Alex Guo <alexguo1023@gmail.com>
To: Neill Kapron <nkapron@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org
Date: Mon, 07 Dec 2026 15:45:05 +0000
Message-ID: <179665830548.1186489.14097977826009512891@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

fsl_ep_enable() accepts a high-bandwidth isochronous descriptor (mult 2
or 3) and programs mult into the queue head, but ep->ep.maxpacket only
holds the low 11 bits of wMaxPacketSize. fsl_ep_queue() then rejects
every isochronous request longer than one packet with -EMSGSIZE, so a
function cannot queue the full mult * maxpacket payload per microframe
that the endpoint was configured for.

Compare the request length with maxpacket times the mult taken from
the endpoint descriptor. For endpoints without extra transactions mult
is 1 and nothing changes.

Fixes: b504882da539 ("USB: add Freescale high-speed USB SOC device controller driver")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
Similar fixes:
  11fb37998759 usb/gadget: Fix "high bandwidth" check in usb_gadget_ep_match_desc()
  4250914d3a29 usb: gadget: udc: fsl: make use of new usb_endpoint_maxp_mult()

 drivers/usb/gadget/udc/fsl_udc_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/udc/fsl_udc_core.c b/drivers/usb/gadget/udc/fsl_udc_core.c
index 878d70b55530..b96eae462d5d 100644
--- a/drivers/usb/gadget/udc/fsl_udc_core.c
+++ b/drivers/usb/gadget/udc/fsl_udc_core.c
@@ -876,7 +876,8 @@ fsl_ep_queue(struct usb_ep *_ep, struct usb_request *_req, gfp_t gfp_flags)
 		return -EINVAL;
 	}
 	if (usb_endpoint_xfer_isoc(ep->ep.desc)) {
-		if (req->req.length > ep->ep.maxpacket)
+		if (req->req.length >
+		    ep->ep.maxpacket * usb_endpoint_maxp_mult(ep->ep.desc))
 			return -EMSGSIZE;
 	}
 
-- 
2.43.0

