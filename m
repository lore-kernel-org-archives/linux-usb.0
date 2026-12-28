Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433275;
	b=WkcyVMBo7WjBcldeuT+AJApx15s2ayK7D1gdmGiCPuv4gafRr2DDqRbUBejD1lhSUluF
	 VPIRPiYs6OFnN0n9mqtoXUUjdf9xoNdqTyOZiAvO8cc4BiY6obTVzcazi2X+4aRfi+diR
	 D0MXmn76QYcmDb3n9vqIca27KWIN7mIRk+OOK+SVdjsHm7hzLNTLJ3ToXf1zmpWtVUlwM
	 KknT/355Z3f19QQysHaS6AEi3lpN6B8hnpbl5i0ubx8srnIbV7piQrvT2cToFxRxBNO6A
	 5CtCCGXM6Jspc2Ebtenioy/nnTVyWLxXHbBeYF91HXk57+eg/VFVTGa9IZ47qoRnTSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
	b=3WA4P8E33UPRsXupAd92PwaaikfhUcWRE+dhGTFclI55d712VH1RA22opotXKLz66Tmo
	 X/ELEarSc30cytSHE7WOCxI7K/ryCBRCtwrMfhoeP1X4xiiDN8ABdh/W1JyNwFpv+rbjm
	 075eX0ixGrG5VuSER18IGoVEiEXcPKP07QLzEJ2WBmWzw7nHg/kGxcCQBsfUj3n9TOR+i
	 seMjwHIrHcTF+hNr6LWvYjDaYRK1BJ1ZJ7hlc8kGzIbB1qfyMf1soOJPiX4DXpFH7qOH+
	 6qjfibL/xMUdOPcd+dMrndvJmj5HtTd+0HXbjIFX/Hatv5KOhPC0NjxyVnppCeRpzNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73702606A31F
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 04:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73702606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9515fb1b8so2995931a91.3
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 20:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798433275; x=1799038075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=wpv0JILjHyD3uFeTkiwnWqX5q4cyoMgZ3DH1Jx8ngloQk7QlDfNp2iE2CWhrHc1kZk
         Ia3JJJIl88n4J1gR1gMrWar1YqaNYfbPFy5DVFQydXNQBUtY/VHwif9RwCmilw3WBMbM
         EvjoD4V6JH2LGBzRK1RBXiQEKr6hiVmBBVoWTokSQ7hVL2hVyzQGFIjG+9Kzsw7z3kwS
         TrrLObdVJgKswehWr3UXoPIm6M7dSYPgaA0Z/z2Jtq6PItjuZOmij3z2TXeetFoaugTe
         Rbb5TuRCoUsFCKq3JZ3x3hYrTdvyRYuxuxLELH9uU94KhBGtfTkOe9/ZWAlobzQWP+cs
         ZK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798433275; x=1799038075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=KSZMQFs/m9+AOaeu3oJTMuv1tg2DvUyY9Tuq3Lf2MetTMXX216E9aRAbRg0wzHhkt4
         B2N/+qEfgGHHTQE3Vk/ClyjyFpLY8+pqcAn52GWmUe5FY2d17IkLozfuv95FbFN0epPy
         MU9sIks7PNn3g7fGEKfPTbDQ6yIwSqxmsi5AaMmDQnHCrcuSDq73EiKSaVnb8Li6kF2h
         X46q7WcXy73EwSvJ/IFAFxcEhpBSAOhUc7hLZ7wYaQ8xrVhVcGMQLT+Ok5gYjOoT7GCf
         FCX8oFkanWN8NkDxdC/gsklAaTEKI6mzU5Ln1D94ya2pkz4iLP2/1ofItILbXG+zA/eP
         YjJg==
X-Forwarded-Encrypted: i=1; AL+hErEHiqYSEvOMz/6Inc8KUAF9jCgoTCMgfS86ck7iLWD2MuVNj9pTDAw5Q2e4y1NPGBQOyV84PVSe4oQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9zhhveo59s8+MAWkW+yOnxV0ZTMJeljvZeWOxROATbzOzAVvY
	v5ez8t2R/Oa/+r5oRx9jS5c5UjKYLZRC2xtvdpokxwG0XbZRf+H1RCWg
X-Gm-Gg: AZFdTZcz09x/FW8aygE3ZkMpXAK9pWJuiAmGnaF2V9DvE9M3binv/Pystjr6xJvcNBt
	BmLvR7J67QnAmPQeKfD0Z13J8lBrKCRLa84MBuG2vC3uZRbpOOWgf5i8ve9d+EAkMY2Qs/Rlfno
	FbzJLnt7lwTiTmDVJWNxOSTCwpLiUjUZdpEB1+dEXSozkebN1Jw0JRTfmp4cfi9EBOsIqkb8Aaw
	snUHmzess4uqcA8EDlTQnGu+8fgyJQU06xKiqHcTjDOlWWijEe5zVmyf18Fy99InO69fW14FB/d
	TxKp2/mxt/ALxGyeGhvl7GXDywDDKTRjCY/pzEpldHRUYy54nEdU4HcieyWKc3pMUNszYRT+o5b
	pPrYC5WOtN6TATU69JiVY0Wv+w7FYNHc85pxf88ZELsQWSfCW2J8XBSSnRWt6hoSSBsW7iSitsU
	baQj/zHswuZHcoehSyHD8DUnFUI0eDKCX6GFTbaRtPXESX2byVcx0SZHkOOJAVQMSF5O+4wCVT2
	bcwVwWOpT9jG4nDc8LpgDjqG0JYyPWG4U7bAX5GP8jmcf5HejhItLko4LtLefAU6zGwbqpFyqn/
	38WyiDEJR8gLUS5E95fY5rGwSdltMwANSioJNk4xq7jk65cmDqoAVbO3XJjclFw=
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15928175a91.30.1798433274509;
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm45672180a91.3.2026.12.27.20.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Nicolas Saenz Julienne <nsaenz@kernel.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: xhci: zero immediate data buffer before copying payload
Date: Mon, 28 Dec 2026 12:47:47 +0800
Message-ID: <20261228044747.2494494-1-r772577952@gmail.com>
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

For small OUT transfers of up to 8 bytes, the xHCI driver can place the
payload directly in the TRB's 64-bit buffer pointer field using
Immediate Data Transfer (IDT).  In xhci_queue_ctrl_tx(), a local
variable holds that 8-byte value:

	u64 addr;

	if (xhci_urb_suitable_for_idt(urb)) {
		memcpy(&addr, urb->transfer_buffer,
		       urb->transfer_buffer_length);
		le64_to_cpus(&addr);
		field |= TRB_IDT;
	}

When transfer_buffer_length is between 1 and 7 bytes, memcpy() fills
only the leading bytes of addr and leaves the remaining upper bytes
uninitialized.  Passing lower_32_bits(addr) and upper_32_bits(addr) to
queue_trb() triggers KMSAN uninit-value reports.  This also leaks up to
7 bytes of kernel stack memory into the DMA ring and TRB tracepoints.

xhci_queue_bulk_tx() has a similar issue when copying into send_addr,
which is initialized from urb->transfer_dma.  Since xhci_map_urb_for_dma()
skips DMA mapping for IDT URBs, a reused URB can carry a stale DMA
address into the unused upper bytes of send_addr and the queued TRB.

Zero addr in xhci_queue_ctrl_tx() and send_addr in xhci_queue_bulk_tx()
before copying the IDT payload so unused upper bytes are always zero.

Fixes: 13b82b746310 ("xhci: Fix immediate data transfer if buffer is already DMA mapped")
Fixes: 33e39350ebd2 ("usb: xhci: add Immediate Data Transfer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KMSAN: uninit-value in xhci_queue_ctrl_tx", which was
found by our modified syzkaller.  The kernel config, kernel console
output, and reproducer are available on Google Drive:
https://drive.google.com/drive/folders/1MVr1AjBZA4N1jBIcqfB95YlB8UGr1NuA?usp=sharing

 drivers/usb/host/xhci-ring.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 7ccd89a4b995..2b7f245e9d45 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3764,6 +3764,7 @@ int xhci_queue_bulk_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 			td->end_trb = ring->enqueue;
 			td->end_seg = ring->enq_seg;
 			if (xhci_urb_suitable_for_idt(urb)) {
+				send_addr = 0;
 				memcpy(&send_addr, urb->transfer_buffer,
 				       trb_buff_len);
 				le64_to_cpus(&send_addr);
@@ -3924,6 +3925,7 @@ int xhci_queue_ctrl_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 		u64 addr;
 
 		if (xhci_urb_suitable_for_idt(urb)) {
+			addr = 0;
 			memcpy(&addr, urb->transfer_buffer,
 			       urb->transfer_buffer_length);
 			le64_to_cpus(&addr);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

