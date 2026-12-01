Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156683;
	b=s5uZmmpLPUt1eCT4FXGLBo3+vK7PO8Sk6ivIJ8OPbdD3tRnCEZzek67hvJCCT6vN8DZz
	 f9P/kBq54VkgEEmGeako57njjcwZcMLBCNk52WYg1Zg1BRhX6g/WK+yxGE0POT6onOV0u
	 sxP5B3Grv0/DZRu5jlY1DPvgt1f9EmUz5nQXavUPsTjtx1YvS736cUfuGtRKM9whWXdxz
	 kH4BQhl2GMDpXUyQhVMp6GWbMD93T0xaOasjryH4n/9BCs9PJ4yMR6UVC8iFLAcgTptTm
	 ZnZHzEzPUlNWwR0P3nTVi8sUUylpDv5irbTObdV8M5UnYLtwU1VP7TmD+VFgoJH4uYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
	b=cAZbm4VbVmXwK/kciJ1/0ko/UxOsx6qwGjPRgXiLHNOSh2YwIkV4sQki1kABBMG59v5I
	 dxt2oDDOeae4Uj2jpzeMbqQxTZHfalVOS+qjeZxpBQw8GsGIuHo2rTB9rYDKEhT/lBBPa
	 TgxvygtKIt/mj8GWsxaNuVTAb0yx+qU5nwqwgXI3mvHRczjyJ60k919zX0lB9+zVweCDR
	 9cT+uMakMdV6pQ6ednTuF+yoKfH6erHxnGabACcVV7ITeQjfQbERNYrAA24zkqQVbUtXS
	 CxSCZnSV9CVq3HI5pQtqkbgV2MpJ6+v3MDcQ4XbwlWiZ7OM9bdoNL2owvHg59Bap9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trailofbits.com;
	spf=pass smtp.mailfrom=trailofbits.com;
	dkim=pass header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=Q3wyVvAb;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E943B606A325
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 20:24:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E943B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trailofbits.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=trailofbits.com header.i=@trailofbits.com header.a=rsa-sha256 header.s=google header.b=Q3wyVvAb
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-385d8a00598so21107112eec.1
        for <linux-usb@vger.kernel.org>; Tue, 01 Dec 2026 12:24:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=trailofbits.com; s=google; t=1796156682; x=1796761482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
        b=Q3wyVvAbfN+MuTcj8q9KLn4h+24cHr/E5oEiMOB0iP+Y3TNtpZXnHc+42R2W6CPiwv
         fcrCQRAhZSurwkXXboM+y0bSZdt9Tfq3kg3LHpZ6GZN4a5q0phOx86XWuUW47yyc5ma9
         X/cspBLzmQ16rUR5APVxo0Nj9oEYk+7BeU+UaCx4STUyDble+0v25br+3MjVhvCTrt3X
         8BDKYJFfN4/7+8IeH0Ixo0sq0Yafcmi98QX2DyIhoBVR8O80vLgvj41h15BqNBatU7FT
         TnlTL1WPI7oKgcwf9zkfhrhB/4Mw3gFpqM2mtL/FydN5BZl3qlpO4aA1ovOlsSOPzLRv
         9YfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796156682; x=1796761482;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D1lgaEeI/JgktdVCK0ziYL4NFS6MFkTUZhzNsfWc6UM=;
        b=ixPE9+U5Z32jdJ/qWGgUb0/13g3JJPlVnpNO7wWWRWkvaDHNS6IzHxgueBfbkuELul
         byGnqOH3eN7bzUfTfaCAN+Yv4YuTTmmzydI3EvqtrpGfJUr7UudCjIiGJOZMRaNU32e1
         OIHrR+NgeCwcEjZDt515PLUHEvJEUuV13HLZkH3A/wo30he/1+9GWyo5+MhV/vXUStnC
         LKrw0BuDssaRwZHaUnOOw9bcIpjWK/D6knxQGCQ03S+S7qE4o+Ef3E9xnKa/+vCwohqB
         aXLGqa3Z1YgVesGLA74E9mGRPGthFhwUPXDZext3SC8eiUlo7nb8FKbUIfVxIdci7EGT
         hxlQ==
X-Gm-Message-State: APuU4Z+XDmRUK5E7/eNgArIJ/hAQX7099DIXtqtDBJi3GvHbS/Bo9Fb3
	s7cir01Ls4Dvp0ZrdNIQnqGl0TXruSlRyXAoZpzbuvJBpQrpcqPfS3xJ3TbLT6dK4XizhIhQPgq
	XKUtW
X-Gm-Gg: AZFdTZcYer5tMNWNSztuvzGcM5m5R8pO5UlctYLXIgTtQLhc1kQobzQWtFJpwIHTEn9
	6dzoUDmihUMFL/oQAH42qfJgIb5sevJTiJd4os9jK7AfsHj9Kce09u30JwtvTfNaPzMs9W2PeCR
	RmRrBxzt/ZxZFlJV079p5Bi0aJdUWMKMTC41YAAO8k8TUms7Pti+cDZHujZGPzWfR1du8aVs0xb
	5aqWoG5I8B+AW5mhiKPJ9IyqWuJ8AP3iI/INO47q7IodeP7mXX4qgpcp5RONK3PnOrgKiddCmUf
	OmWDpXlMyNNGoTkU79LC2ytPvcKKR+kzwbIA/kyXV+LKFZokS16kW8Ptfi3Ujg1bqbNfaOC18MZ
	8tTWP+bpVzgmdOYwsZ05ro2fqY9D7OPZEIHNQ4F3efX3BYN6OnGVwwJkn6eIeaLX1PTfGMwSFhq
	dj+tMyPguacpE9l6cXEMWNXCXxKelLBTZ9/s468mscbXXNJlON60mtlZVRe76ZyXhTHcliDkt1x
	PwmP4uxaKTLwKACdzTjptK83nTdo6IPNEwYzeBTRE5NdVp+jJBgbxO/K7mB75pKXnVfPzYZ4erP
	SmQGLbrPRzyPrKm5J9QN6Cs2LKigAk1H5ivEvcJAeiqelZ61PO5EfLFxGXBJ6qyvr7QRgAjtkji
	R6TKX75VapAhV5ZVSoRtwDjvC
X-Received: by 2002:a05:7301:2419:b0:367:185e:867a with SMTP id 5a478bee46e88-38571027a5dmr40650889eec.38.1796156681959;
        Tue, 01 Dec 2026 12:24:41 -0800 (PST)
Received: from localhost.localdomain ([2603:8003:6d40:6669:64d9:8f5c:3d5:8f62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47674759eec.4.2026.12.01.12.24.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 12:24:41 -0800 (PST)
From: Artem Dinaburg <artem@trailofbits.com>
To: mathias.nyman@intel.com,
	stern@rowland.harvard.edu,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] usb: xhci: reject bulk transfers beyond mapped scatterlists
Date: Tue,  1 Dec 2026 15:24:40 -0500
Message-ID: <20261201202438.32470.9674.04-xhci-sg-length-patch@trailofbits.com>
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

A bulk or interrupt URB can request more bytes than its mapped
scatterlist covers. count_sg_trbs_needed() counts only the mapped
entries, but xhci_queue_bulk_tx() queues TRBs until the requested length
is reached. After the final entry it continues from the last DMA address
and length, so the controller transfers data outside the mapping.

A USB device can cause this mismatch.

Reject the mismatch in the existing counting pass, before
prepare_transfer() changes the ring. This also rejects an SG URB with no
mapped entries.

Found and fixed with AI assistance.

Fixes: 86065c2719a5 ("xhci: don't rely on precalculated value of needed trbs in the enqueue loop")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Dinaburg <artem@trailofbits.com>
---
Compile-tested only: xhci-ring.o builds for x86_64 (allmodconfig, W=1)
without warnings, and checkpatch --strict is clean. The unpatched
behaviour was confirmed at runtime in a QEMU guest; a reproducer is
available on request.

 drivers/usb/host/xhci-ring.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index a1fa188680f5..a5053c8b49fa 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3446,7 +3446,7 @@ static inline unsigned int count_trbs_needed(struct urb *urb)
 	return count_trbs(urb->transfer_dma, urb->transfer_buffer_length);
 }
 
-static unsigned int count_sg_trbs_needed(struct urb *urb)
+static int count_sg_trbs_needed(struct urb *urb)
 {
 	struct scatterlist *sg;
 	unsigned int i, len, full_len, num_trbs = 0;
@@ -3462,6 +3462,9 @@ static unsigned int count_sg_trbs_needed(struct urb *urb)
 			break;
 	}
 
+	if (full_len || !num_trbs)
+		return -EINVAL;
+
 	return num_trbs;
 }
 
@@ -3691,9 +3694,12 @@ int xhci_queue_bulk_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 	if (urb->num_sgs && !(urb->transfer_flags & URB_DMA_MAP_SINGLE)) {
 		num_sgs = urb->num_mapped_sgs;
 		sg = urb->sg;
+		ret = count_sg_trbs_needed(urb);
+		if (ret < 0)
+			return ret;
+		num_trbs = ret;
 		addr = (u64) sg_dma_address(sg);
 		block_len = sg_dma_len(sg);
-		num_trbs = count_sg_trbs_needed(urb);
 	} else {
 		num_trbs = count_trbs_needed(urb);
 		addr = (u64) urb->transfer_dma;
-- 
2.39.5

