Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359233;
	b=R6vuhWr5hopy8MpeLo1GyTX3kHrZRRiu7FaNl+Pz9zd9AR2qBuTomV3Sq1AXVL8Jrssa
	 KScLUFSzEJHoXMCfPKa1gLzROHOf3mCYK7T9QgKvXoVQMpOTVS3jF/zFf+ibfstJ5T4mW
	 CipZ8zxEnUJHAEMam0Fw52FVXzTv0InzoNEC/3NgP+NmzXfvn2iSDHeMZzcBndc/tTTT9
	 3TTLx9jwhGYnB/LqACAbkdNUHCclPEpF97Nid2ZWitx1/OKqNFbmEBl/O0lAgbuVpcgnH
	 szlD6w0AHYjHxBavOcMHHno9274AH15n/pal4Mv4IkWUoAn7E0wRFEMFVcshalQsQtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
	b=QHfE8wLu+pXWe52u88Wlrie4taY1AWiNkyHDkgMkNz14cxaPtCMmI9zT42EVwenRB+/i
	 V3js28ivv18dutUwfqUxsBrgJOQJbzQLgg1pueqqsegpYcQVZLqIQ8/fwsTQWKUK022Xa
	 rn3UvEBm2E5j6iYmy45wSyHs8vlsHVL3kCVtnXfW37DDPCsREYKRGO5plyrj+O/dObJKd
	 VtEcg6JPY35x6JgBICEzrKe3okPZcUxNshmrLdtLOna5SrFZo3cj6XbKP6541r+C7Sejr
	 OmaZD6t87BZ5XBH8pWqSefCaO3Uyg7R2/xMBuCEmpbQJbSGvzglJMo+sPDOt79wFDFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeV24Y0P;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E4E606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 08:13:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66E4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeV24Y0P
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso5546453c88.0
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 00:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359232; x=1798964032; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
        b=TeV24Y0P3KeXgZCjO4oFAffZwp2sB1k8sI4WrEqeGZzB2gpGflBJIbYiLxJ0bisg7r
         Qy/h8klo4LiDqAZqs0OIburR6bF4lpY/0sntAfhHJAASGaGMSpT8PMkcBeYt9HbFJNks
         b01rDPswa7Hfna35dOF0TZ/Z0SgiDAjRe+tioeaSpHfLc4uPxRXhF+vl5VsUJqUIPwWo
         OpWnX93TbTG1S6Pmrs8jWPMBA8/ooWdBIziAi/VkDNs9VnQTpKmYQqYf24I13xJXXywY
         rZeurLi6nPRN5rV/Oln3zjkS1WL0g0C1457fj4LZdJDoBt35LBKilzT+x8DznuNyO0q0
         5gTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359232; x=1798964032;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RyzNVWC5kObqDgiHaejj6PpuDfsjEGaXNhIlo5fUlV0=;
        b=ZITSXJpNb2LCQ+RMYAfxF+MYbnSFzVppc5HOSz2GmTYm5GyjAHcrYaB3dN/xtH1w3q
         2Qc8K8oqkCZk45n/4GsAJ7F2jgZ9qIFQblpCTbgfUlDBX+elFLxL3x1qJI6jrWHzD1Fn
         h6un2vIeonT+VTzhAldil8mUE3ojv5VtZIZJ2zwD2OL7JecfnXQdUriTVNRSDZNsgdcn
         nnzf5bQzLJzYE+yAEXesdkw7VGXBYJTSmpazO4uAkVRWvz+qBDyXNEeiDB7kC8AtsfB0
         l949ZNRcgeEaK5reB6L5McYIBVZdtqkeRKPWlEp0IUn0F7jJTvnVXaXu0zqAuryybssr
         vfbg==
X-Gm-Message-State: AB4q+uGZaSSvybN6Fo/Ctfl1h23HgxJchwjdcTtPTnBDxKV/WymQyYj3
	ER5fiJh7T6eA3YFZbzavB+U6mSt2kyP/PDpwHCNI56D3ij6vf7KnqEaIPgW8hw==
X-Gm-Gg: AZFdTZczalnxiKeJF7fJ4JPSuirtAviDNwqHtdxC7JXGDCjj7Yor6tTdmz+qyCIE3Ab
	HjQwdGgvGUHcCJm9yJ4nrFgiCCLLVoCuWm2xKeoFrGyBj5in/gkDwhdnaVG88YfJtIEMYJV7xZr
	YRFmQ6eiUjkfYK4yBEqHo65G7xtYOoYKAsqxKI5/iEEC9szToH06SSU1yYu7KCalYC6282x3/kg
	vKf4MYQD7Fj2Hp72uIw2qeAbF10OyI2hId5mg8ESIQkuvPteLxYbZLCr3W8DduG5iijJJ90X9AL
	1GjiFm1gtA1TGYaa1BmMsY26L9Y/DYXWcmf38KZhqdqA9E8MARxBQUBtP8EpmI0lD1tSAdD3j6o
	X5msdlADe2cHIQHE9+MEIwl3ArGOwHUx/nRW0oGprsSx+761B3rw6JRQ6HLJudXQedgDQBTFRcq
	NGIf3KJHFYa+obgD3X6gtLrdtYiRfnnNnsd9p5CFs/aomqhYdXGDp0PHWZl4FIjYvn2uJp8TfGJ
	j4wxkk9xnKs2B3aT8jBpYoHQpAo2rUqUhdZbz36zrtj73R1lLh9zKq+petDVmwg8p1bPS/yYMXG
	K/x98m/Xsqb2E8iifmFf9+iVUOu4F2tQtUzLZQdYhnbK495Wy0u1FZkv/2Ffjw==
X-Received: by 2002:a05:7300:504:b0:387:4867:8052 with SMTP id 5a478bee46e88-38b145b4ef6mr25976374eec.0.1798359232387;
        Sun, 27 Dec 2026 00:13:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm48281115eec.16.2026.12.27.00.13.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:13:52 -0800 (PST)
Subject: [PATCH v2] usb: usbtest: avoid a divide by zero for isoc endpoints
 with maxp 0
From: Alex Guo <alexguo1023@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 27 Dec 2026 08:13:47 +0000
Message-ID: <179835922763.1339598.209093005744163920@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

iso_alloc_urb() computes maxp from the isochronous endpoint descriptor
and multiplies it by a packet count that is at least 1. It then divides
by it with DIV_ROUND_UP(bytes, maxp) without checking for zero. The USB
spec allows an isochronous endpoint with wMaxPacketSize 0 (the usual
zero-bandwidth altsetting 0), and the USB core accepts it without a
notice in altsetting 0.

get_endpoints() can pick such a descriptor for dev->iso_in or
dev->iso_out, so running test 15, 16, 22 or 23 against a device like
this hits the division by zero.

Return NULL when maxp is zero. The caller already treats a NULL return
as a failed allocation. The same kind of check was added to
alloc_sglist() in commit 564e69893c63 ("USB: usbtest: prevent a divide
by zero bug").

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Changes in v2:
    - Fix the commit message: the affected tests are 15, 16, 22 and 23, and
      the USB core prints no notice for such an endpoint in altsetting 0
      (Sashiko review). No code change.
    - v1: https://lore.kernel.org/r/179811253157.3896389.18078345190041347404@gmail.com
    
    Similar fixes:
    - 564e69893c63 USB: usbtest: prevent a divide by zero bug
    - 8e58b7710d66 usb: isp1760: check maxpacketsize before using it
    
    Build: Compile-tested with x86_64 allmodconfig: drivers/usb/misc/usbtest.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/usb/misc/usbtest.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/misc/usbtest.c b/drivers/usb/misc/usbtest.c
index 8759df49be28..6ee8e0b76931 100644
--- a/drivers/usb/misc/usbtest.c
+++ b/drivers/usb/misc/usbtest.c
@@ -1991,6 +1991,9 @@ static struct urb *iso_alloc_urb(
 	else
 		maxp *= usb_endpoint_maxp_mult(desc);
 
+	if (!maxp)
+		return NULL;
+
 	packets = DIV_ROUND_UP(bytes, maxp);
 
 	urb = usb_alloc_urb(packets, GFP_KERNEL);
-- 
2.43.0

