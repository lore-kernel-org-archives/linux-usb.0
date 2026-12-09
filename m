Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802624;
	b=Sn+LsUkKbHBNaFCOPsMe7JQsHNtGAEb3PKS7GBSsKng3dXdXbymFDrPhpfkxgkdzBkFA
	 nczPKpj4K/hB1a2J6Os7EKCep7WAKTcZqmx0HLhDqZEgQS098ydKiU7u5D3cnbaVf1vNE
	 AGnxesLVTFwXkjOLx1oS4BnlWozEkmuPSZ6JGglkSpg4pkEKmRsZb91pnvymeCvZMVfej
	 pRv0bRk+x+xkjtqRi2jdYp0+Q4tf3thA1fYAt3is10j2Uy3jQvNGVQu65cZ7fGM4ofl6V
	 +dZyYUbgGDrceSIG3bLV9ZrcFk7LHFaPjNTRJvDJ8ICZHMZDrSKc8i7p4u2MIF1sQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
	b=Si/aB6swFr6l6IMR/dtPZlLbzJdGTubWFHEdu6LuHTM4WrE9frKBaTK0cGcA65GuOmOs
	 aN3HcyAfP9x5jN3+/vfi5l8Em4VYgkf8LMu09Iv+nMWuQPluM+PZHaVxxbQ7h9A936GLD
	 ZCtoxeOefhoLlyNyRuJuSsygk26V9xjQIshDRFJSZk5p/56dNeCy4rUcb95fDJcGBkpxh
	 BPDUE/9nzgLrr6xx31RdCFC/KVW//Y8l/isarQZVOUuUm6lKMTyIaLv2wCaxDjUj4c2cm
	 F9NmT1oTUfctEaH1Q4m3IW46xapeJCG4iZ/dK+Dp80r11QrVAPD1P7eb6BTkFOoJX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Nw5xegBV;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EC65606A330
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EC65606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=Nw5xegBV
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386ab9ab619so1082740eec.1
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 23:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796802623; x=1797407423; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
        b=Nw5xegBVhtIGqNVIKX8bOg9YG3z/XRscBEl08HVFOnLARnGBPTD9hLKLrq0W1+hzB3
         pSDmq3TH1A4nTIz/6SE4J1LFy3HsBZCTVVGuK4wyR51HDq3MfU90tLLCFwgNr65GW5cS
         b/yRq7PlEQOgdIXdJqMdXoaTkE2s9Bnf2gk6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802623; x=1797407423;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wO/IzdtdUbs/5p3Rq4WBssUdfwVXulvEFy2RCDejKSM=;
        b=ET7NprM6h8zqa3J2se5oUdaX+GcKclYZ4ayejun5S0a35WlYYhrx9LuHghZeycf29K
         UaV7A6Xm+8xAdUjefnSj/wYtrsUAD27Bt3ImHIyL0wqn5ZMzrVpP1VLRmvJjrwdLU0rO
         0mkJFIdUvF+/wgfDhNiQSyCWZ9Ut1FIow7HJvC4NyobiAEB2pd24QUSp90+/BypAQmC0
         U+eofjuQWHcz5ifOKMhqlErDBuJaXLGTRAk/tYIRNbItuf7w40XiXu58Xje2OJA4HR72
         f19p2Cdf6yVKvY77t6EGrYTkJuQDvKDIuqa82jeqYhbV9VzO590xaFPzVaOgrLjlF1p5
         l+bg==
X-Forwarded-Encrypted: i=1; AL+hErGPxw86M8zRVTs1tUmFPj0VHXK5vFKJPrlMATQWFqciWUi9sxXtYJGD0PqdoMZnuXYuuIv5iFxpudc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt4PJ0fEhEm0lHnkCsNdkccFBfDdrkmAR/I03Gjq0JPp9oix7Z
	CJbvAm74s4J6gl1Ynv9Cv/UdcmhBTd4cokqVlJYlEWK72jeIllNQGBkSrSK9CwPDMhc=
X-Gm-Gg: AZFdTZfrGbeQcVWCYcMqrGWV2HTqmMdcPcNAnIcBsVadGtrPzl8Kj6KUHlNesaXpbEp
	cbJ5h3Pz6LGGDbNfLNnbS49RDrG2gU4mb3TRFlFl4liBo50KlRUtbcwm7g/x8z03qO3DfMrBkIW
	0++ipJ2PzF93bhD8Xzh0mc3yIT4ujlzXYPlfQx3ChnD6Nc7tx98aUbwMUY8iez5scdX4FNQFQ1v
	F/YmUD18J4I7QmZeKp2kn7rofvIdSyfXcJnxcOVF35eA4JWExizvOie44A981OwWEW9LmQTaI7Z
	NIIxAU5dnUrWk4DAibNcK5Sb1wvnflWlNqVts1gs+m6PyGlJkjGGvSl/gjgkHcJvzz1cqA9glXe
	FjD6SdBwepIcvZbdBNnuncPCv6MKTx2rwLjDRr6qEHKZnFU5S7QcR7BwjY5V0yK6ovP94jBbUqb
	n+SrkBDmKQmyHWzDEJ99mY0T8ztKdzwfv3hKjMcL1myRgfZvKss4jlPzqf78UpJ5Ae1aOKka3ct
	21MVQw0K2hvWD4M7c8a4GWhvYmurM1+gFKVNbJ0WpBZGMmd8/I4/SJQ8SDgdW0WhTqx6i97lDFZ
	g1Rc8K0/v0YYyXSV4KrnPlVC57UYYqwqpisESsaEvdmXaBSityTzH7KpizBb0Hn0PcO4sN6RSKc
	S61kywHDYFg0jVoNMtgsTgPw7v2tqxTfEWflt/3VLUHzSro/OyhfSvKjUbs5BTzeO
X-Received: by 2002:a05:7300:214a:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389c0770e6bmr1554638eec.10.1796802623283;
        Tue, 08 Dec 2026 23:50:23 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm6818721eec.22.2026.12.08.23.50.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:50:22 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Jim Baxter <jim_baxter@mentor.com>
Subject: [PATCH] usb: gadget: f_ncm: keep each NTB within the skb it was allocated in
Date: Wed,  9 Dec 2026 13:20:17 +0530
Message-Id: <20261209075017.932393-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

ncm_wrap_ntb() allocates an NTB with alloc_skb(fixed_in_len), the size
the host sets with SET_NTB_INPUT_SIZE (2048 to 16384).  Whether the
next datagram fits is checked only while an NTB is open, and against
the current fixed_in_len, so after the host raises the size the open
NTB takes datagrams until its skb overflows.  The first datagram of an
NTB is not checked at all and overflows when the gadget's MTU has been
raised past the skb's size, 3776 bytes for an input size of 2048.
skb_put() catches it:

  skbuff: skb_over_panic: ... len:4558 put:1514 ... end:0xec0 dev:usb0
  kernel BUG at net/core/skbuff.c:215!
   skb_put (net/core/skbuff.c:2661)
   ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1110)
   eth_start_xmit (drivers/usb/gadget/function/u_ether.c:546)
   dev_hard_start_xmit (net/core/dev.c:4086)
   sch_direct_xmit (net/sched/sch_generic.c:411)

A USB host can panic the gadget this way on its own with the default
MTU; the cdc_ncm host driver does it when rx_max is switched between
2048 and 16384 while the gadget is sending full-size frames.

Drop a datagram that does not fit in an empty NTB, as the driver did
before an NTB could hold several datagrams, and send the open NTB when
the next datagram would not fit in its skb.

This was found with syzkaller driven by an AI agent; the fix and this
changelog were drafted with Claude Code and reviewed and tested by us.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested with KASAN on d70570cf8003, gadget and host in one VM over
dummy_hcd.  Before, skb_over_panic in 2 of 2 runs with the cdc_ncm host
switching rx_max, 3 of 4 with a usbfs host raising the size (the TX
timer can send the open NTB first), 5 of 5 with a first datagram larger
than the skb.  After, 0 of 2, 0 of 20 and 0 of 20: the NTB opened at
2048 goes out with two datagrams, the big frame is counted in
tx_dropped.  Ping, UDP and NTBs of up to 10 datagrams work as before.
Reproducer available on request.

 drivers/usb/gadget/function/f_ncm.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 5b28b871b0f3..edcfd99fbaa9 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1030,17 +1030,27 @@ static struct sk_buff *ncm_wrap_ntb(struct gether *port,
 			put_unaligned_le32(crc, crc_pos);
 		}
 
+		/* A datagram that does not fit in an empty NTB is dropped. */
+		if (opts->nth_size + div + rem + skb->len + opts->ndp_size +
+		    ndp_align + (2 * dgram_idx_len) > max_size) {
+			ncm->netdev->stats.tx_dropped++;
+			dev_kfree_skb_any(skb);
+			return NULL;
+		}
+
 		/* If the new skb is too big for the current NCM NTB then
 		 * set the current stored skb to be sent now and clear it
 		 * ready for new data.
 		 * NOTE: Assume maximum align for speed of calculation.
+		 * The host may have raised fixed_in_len since the current
+		 * NTB was allocated, so check its buffer size as well.
 		 */
 		if (ncm->skb_tx_data
 		    && (ncm->ndp_dgram_count >= TX_MAX_NUM_DPE
 		    || (ncm->skb_tx_data->len +
 		    div + rem + skb->len +
 		    ncm->skb_tx_ndp->len + ndp_align + (2 * dgram_idx_len))
-		    > max_size)) {
+		    > min(max_size, skb_end_offset(ncm->skb_tx_data)))) {
 			skb2 = package_for_tx(ncm);
 			if (!skb2)
 				goto err;
-- 
2.34.1

