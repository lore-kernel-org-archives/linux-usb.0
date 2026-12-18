Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578852;
	b=XKnpxA3PtMP7lBgZDUP8xPMZ00VCaLm5/c0oFdi3Zv8d1oPOpAhdKb5JXpzijCsv7u04
	 p6O1+/FOP/kimiIf22HNTXadZhoRxtuoIaPTfY6s9LwuyYmN1tDzPPzQnr61gVFUWRMwp
	 oF7GL1YvSZtgyX3WKb96fUCYN9GqLwpeitHHkclIG4nUFI+JY8dVNxoVbVo3U44cN7RGk
	 opXncavS+flg57Yt24rb0mVhZ0L9b0rXZvt5G10WuGvMKm3BY72kEMgrHS9cTn4AOCzYo
	 X10+kglx23AK2x6CyQzcOgBZQCrszyyYriClWTJ2Bdw8122UV3CTmoVthFTc7obITpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qs3iZnzN4uqF0/CjnRgT/eTDbjecME5YxFaGruRvgRc=;
	b=28Rq7eC30rzSkgTy3BsvKrGpemIL4l+mjyfLnt/JbJhMgILexGA5GfaWzsftYwhtaz9E
	 T0rb/khLbQODo33NKMdZQqdoh6ZOI8U6VxNrLnBSKcdrLg4ekRwmx2I/ZuLHzDv+6ElVm
	 gFk3aCu+qhwfqdFMbo6uZi5aalkzAVu2AukDsBrpR1tYLtaH9RWdBzqo/SUBg/2v7r9Fv
	 S5WZK9RF0wJHV0Qa5hvJCQIpMYQKdO3HqJ9YyTV4feC0re7+DcExmQpQV3st/V2Log58v
	 n/AnEbpzrjRVjjSoywKi4imf9kGnsTNTyfw0myDGgTc4nYcSETUUlQRdJtJVYH23Jaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ur9OKScG;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378A1606A334
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 378A1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=ur9OKScG
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1146952b3a.0
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 23:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1797578851; x=1798183651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qs3iZnzN4uqF0/CjnRgT/eTDbjecME5YxFaGruRvgRc=;
        b=ur9OKScGkVgmlJ5efNNGRxk1w7TbeNbH1M59eWp/8L884W3vU9Bmp3DT8nckjAdwIT
         1TUk1h2AYWs1UORAmCu2Zn4551Tb+QQhigUXo9kQxC8oemAAhlu91m2Lwp9DQYwNYqY8
         OkD7sdU2uADYuumydIIoseq8OpoNrZ+kRwEnLsYW+MsVCPwL725TUpm4M5CjY86LDxAp
         vIpNLr9SzJgiKBosTrQYnYLmjNLEfY2LGkdSgctd/X11G4jtixahS5zZbwWguyThy9Lu
         /tbFa6syerLcNcg3+SYYgFqnthlJgPbvrCU0RF9mBlRbWRg2xbHRo84zyMELF1VdA2zb
         /U2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578851; x=1798183651;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qs3iZnzN4uqF0/CjnRgT/eTDbjecME5YxFaGruRvgRc=;
        b=j/yEehmLpde6hx72IZWQaVRFNjeNQaE1+ziJAr8EGxf2fH4Ln5mVZspPFWmFoaSufx
         4Cjpg/TXPMziG0CDqvipDuIk2dcvuWN42Zj8Ttx3kl5TM87p++M2kW4ggPTPQMVHsgOb
         npIADCIQuWERuzPAJ7whMQooMooCJ08T7kOQiIVxBd80Ld6QNa005pYyPfYNIHK3Mrov
         +f8F6AMnaI7mZQrTNBR85hDF/r6PO1CITPS81DYBN2jD5adotuMSRZKG802EVLXDGiz6
         Xm5eZCw6+CPQwuk0OOsWk6e9BQPMJbOZCaQXDQGH9f0EisWiME83FR8g1RvBpM4m0ped
         yl6g==
X-Gm-Message-State: AB4q+uGB9aSQ10+2nq/gnq7QHE7KOT/xL1C1PitIsig7by5X8UzMxccE
	dyP+O9zH6wO0+1fPvuSW22fVRWDVcRSjnMHnbqWKr77epOkhXQwr6F8D4fucQF4f7ZT0ofiAiwI
	sxVsQXo0=
X-Gm-Gg: AZFdTZdevaNWcK8JlhR7H2CPwGoqGSCO+p/dd5ODiKrFhr5r00EYhd8eShCMVLQzWwT
	c964VzKUPo19GX7EaJsW3h3bZyT1makPjpFx4ZjoAxy+5UhW+b7Ogi2gemVGjTRphhIYaYUvYvS
	GNbOC6rxgwb/ndp0++I5WHjEjNjHpls7Nf6gKjOb0yiWGnKkMHt7wAwpi+lFsrx+PoxUk7qymAA
	DK8yhxxqb2xoKpWqA7mwGfj7p0YHw0OVBMt9MU27q61CNE8IIWlluRnNiUFv++ZM8E97ZDxQR/B
	xB5owtvoXM4lkYqiYHo99byDoYS/vGIR51KVoyHCIJa0OqcmXDEVaPDfrYZjRnCXLK8p0cm+xWC
	GBzgvuXFs1bcwdPqunKefM2COeod1KjtbrMfg8kC73X/t2nrvYOEGIMG0mTlSNd26Yy+LrXwh4L
	F1YlKSHQ3VgKNx75dv5kPGkCqytaQIS6xHaPXSiHtzqLZV+8odBIXUk3VCE5LfO5IelVVljfr0P
	Q2o4QOM1HrJat/2o37xQrL+wkBa3SFrwbWOXGNm4G9ZLvQDCl2rYANJ3071SuRGmQUwmUaw6nr+
	cp+AGVor/b5xOQ3Pu22gsSL1XY3owIlt+g43Tye8kPwmaEQ8bKZJazonM+/GFJI8fuBdhFNEmDd
	zyhvxqFGgYiGV0iBMf/N1oLtsVYlYG/oxplw=
X-Received: by 2002:a05:6a00:887:b0:8e3:a9c5:4877 with SMTP id d2e1a72fcca58-8f2121bb465mr3797601b3a.51.1797578851472;
        Thu, 17 Dec 2026 23:27:31 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f229dceeb3sm1118298b3a.32.2026.12.17.23.27.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:27:31 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org
Subject: [PATCH] usb: gadget: f_ncm: dump ntb_ptr offset and bytes on bad NTH signature
Date: Fri, 18 Dec 2026 07:27:30 +0000
Message-ID: <20261218072730.3477404-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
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

When ncm_unwrap_ntb() rejects an NTH signature at parse_ntb, it logs only
skb->len (with %d instead of %u for unsigned int) and dumps a fixed 32
bytes starting at skb->data.

This has two issues. First, parse_ntb only checks that to_process is at
least opts->nth_size (sizeof(struct usb_cdc_ncm_nth16) is 12 bytes), so a
short frame with an invalid NTH16 signature dumps bytes past skb->tail.
Second, after looping back to parse_ntb for a trailing NTB, dumping from
skb->data logs the valid first header instead of the failing bytes at
ntb_ptr and omits where parsing stopped.

Print skb->len with %u along with the offset (ntb_ptr - skb->data) and
remaining length (to_process), and dump from ntb_ptr bounded by
min(to_process, 32). The check immediately above guarantees that
to_process is positive.

Fixes: 9f6ce4240a2b ("usb: gadget: f_ncm.c added")
Fixes: 427694cfaafa ("usb: gadget: ncm: Handle decoding of multiple NTB's in unwrap call")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
Notes:
- Target tree: gregkh/usb.git usb-linus (currently at v7.4-rc7,
  base-commit below).
- Runtime testing: tested this identical diff on an NPCM7xx (ARMv7) board
  running v7.4-rc7 using a configfs f_ncm gadget bound to dummy_hcd
  (high-speed, 480 Mbps). After unbinding host cdc_ncm, injected three
  crafted bulk-OUT transfers over usbfs:
  * 12-byte invalid NTH16 header -> logged "Wrong NTH SIGN, skblen 12
    offset 0 rem 12" and dumped only those 12 bytes.
  * 64-byte valid NTH16+NDP16 plus 20-byte invalid trailing header ->
    logged "Wrong NTH SIGN, skblen 84 offset 64 rem 20" and dumped the 20
    bytes starting at offset 64.
  * 64-byte valid NTH16+NDP16 plus 40-byte invalid trailing header ->
    logged "Wrong NTH SIGN, skblen 104 offset 64 rem 40" and dumped 32
    bytes starting at offset 64 (clamped to 32).
- Not exercised: NTB32 framing. An equivalent patch also ran on downstream
  Linux 5.15 and 6.12 kernels (this patch simplifies
  min_t(int, max(to_process, 0), 32) to min(to_process, 32) and switches
  skb->len formatting to %u).
- Build testing: compiled drivers/usb/gadget/function/f_ncm.o on v7.4-rc7
  with ARCH=i386 W=1 KCFLAGS="-Werror" under both CONFIG_PM=y and
  CONFIG_PM=n (0 warnings), and cross-compiled/booted for ARMv7 (NPCM7xx,
  GCC 15.1.0, CONFIG_PREEMPT_VOLUNTARY=y) on v7.4-rc7 with 0 warnings in
  touched files. Not compiled for ARCH=x86_64 or ARCH=arm64.
- Tool-assisted preparation: Gemini assisted in porting the downstream fix
  onto v7.4-rc7, drafting the commit message, and running checkpatch.pl,
  compile checks, and the v7.4-rc7 dummy_hcd verification script.

 drivers/usb/gadget/function/f_ncm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/gadget/function/f_ncm.c b/drivers/usb/gadget/function/f_ncm.c
index 5b28b871b0f3..b98fefe8779c 100644
--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1203,10 +1203,11 @@ static int ncm_unwrap_ntb(struct gether *port,
 
 	/* dwSignature */
 	if (get_unaligned_le32(tmp) != opts->nth_sign) {
-		INFO(port->func.config->cdev, "Wrong NTH SIGN, skblen %d\n",
-			skb->len);
+		INFO(port->func.config->cdev,
+		     "Wrong NTH SIGN, skblen %u offset %td rem %d\n",
+		     skb->len, ntb_ptr - skb->data, to_process);
 		print_hex_dump(KERN_INFO, "HEAD:", DUMP_PREFIX_ADDRESS, 32, 1,
-			       skb->data, 32, false);
+			       ntb_ptr, min(to_process, 32), false);
 
 		goto err;
 	}

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

