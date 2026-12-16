Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413614;
	b=NL+qG3nJoXPudpiE0/0WaQZAvOgHuwkZSKXkRROoxkmWhYpteV8n/1HdtJpDpxQ254w1
	 8V9yGTq5Vd6IUKW1R9KlnQLkVIA5W8bLWPOnMBtMU3L8eDWgFeHM7fknfBe6S7t9kcns8
	 htFsWTUsTZpKN8DPcUrNfASZ1q54Fh1ILhdpCiSxmI3U69q3aSzTae9MpLlpJXtTmtQ3/
	 Ec6UHDS3+aOtf/Xoe2LND+0osDEpyo4Jq0QvJvC0EzJ0Czd+W6Lw7zt9tBhc+BszLyYsI
	 bC7XD041ejHs0uyGnj3GuhGIMx//015LIrqnG84sBPKnk8FMIEKiPpUjHaDtKDmOB4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sYrPIbWNPIEpoxIvGMP5OYRF0XNAVwTJyeaZwt3AnQI=;
	b=AdLSbxEjj3HgZbImcSp89cHo+5tBV7bBXG6RcMa4Q8QQWVeo/N3J80MJ+LeMqKWhLGXO
	 zHjQwHKETeGU+uhnqUr7fCkHiGRF44GFZY8qEza5AxOs5SjNpbJJc+XFuPY9F6F0tcrs9
	 rJIX1GyK7Be9UKmDXIggCrfx7lA22VlYAt1fEi8kj/68n252qLZv/Vuo6DdeW4jYZVLKd
	 DTfotELjBfyhVlpSsoAzSIC0grWrvypKCl+hXah/VC9RuRxQCQ1btEyKg5yr9C73n4JUD
	 Rc5B82iW+tvWIfW5NrTARjhSra78pNXagg81A3VHAW9aoq56X34Jp8K9dOJNQcG37jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNS182F;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEDF606A31F
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 09:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBNS182F
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so2016505e9.0
        for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 01:33:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413612; x=1798018412; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sYrPIbWNPIEpoxIvGMP5OYRF0XNAVwTJyeaZwt3AnQI=;
        b=BBNS182FQRwyKOZsDsmKNsvp6JsimznX53GTAzhWc5IxH/2+SJboj5OOH6TKw3N07X
         zY6wNVg12b7SFnspdk4VM4L5IRZVqoUzcX/C1IVHeNEnfqIesZHSiLZvg4m7Z5i1AqBn
         UJe9KEtjQg963LqI0eaTSq/jspxi65TK6IJkYY+V40tjH/u3mObcwf9oj3Rj0PknVyfi
         lsKlmJAD16QQETtfvaY1ofzkaXliTZU/9WIPMmugDRliE9qU0BU5JmmMG3Ij2s5/B9k4
         uI+pBJFKshlxzPhtPsY+mnpeOF/mAgDZ4RD7mHiYUZZL0EcCZ8HiK6iW347du3vn88wr
         dPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413612; x=1798018412;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sYrPIbWNPIEpoxIvGMP5OYRF0XNAVwTJyeaZwt3AnQI=;
        b=q22fJEikV8EVHIYACcrMhwfprGG4qOwsqIf4+v8/qyCdOrFDgqYpKJ4C6f+wgliFxO
         PUohIp5YP9uasMu5st7dhLTS4J1Us0hw2O3KQo3nYNw/3cL5SZAXuy5+pgzzkyjI/kxn
         UgPHUV0JpNxFIT2LfD1qaD+o55FIFVdKnqtqmXsLMJn7tg3LH9pUnMSf/NbwzdS2unY2
         HwrPTOuXqIb/I4umfRlm/roAKB7L1NC6Uqd7jEiK5Bh5kb2dfl6WJB3LxCE2aIIYcRKt
         EC00gOv+BxfbAyoNIZe9XMI/xbdhCEAYQlZY4soJu9AsDtA6wAqB+eTJVoGWwzzPDVRY
         p5Pg==
X-Forwarded-Encrypted: i=1; AL+hErH2TKEPvas3Fk7DQNkNAv0W171M6fJ5oHgEZjGnrCGKGv7exntpsAtOVcncGVm//dwjW8MsiLN3Hlk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoyOP2JDjfkposDpfEG+KnPaQpgm+SvvdTY5NLt4SLEoHLrDfb
	x+BC9JwMx8PsO012/cGPQ/nkTpCxxlhIOuH+4AEamUl4dQhml8a8XTIV
X-Gm-Gg: AZFdTZduuSDQmG8v3ACjoz7x/xnVnC/8o93nwdnbhp19yCmGj/vPXNcZgEnzG7hSiA/
	kA2L5WvLB22zeMD7t/GTXDdvIgTZ/UWe4V3Z7XVQohRv5QSwptMObHzCAM9rsbBEKNuYZx8VMKI
	txJ4Bwh8Uxi3dY+ER2h+DhZnkdimfBY4xM5ReKkRVWkS5RJ/PQwuffI6kctUDz2Oc2zEVtN/h4y
	eSX9hQoWjiJiwVcFhJk9+FYf7sZIKUKsGz/mBelzFTPbNd9hiLlrViBuGAcG8jntwg+CleDzDPq
	0YTk8oDHbQ52OCjunEj6IhoCBOsl1E67lC4V/VtJQemB/Nh2raHMNqNAf9noIJJgjxFjIOYYxWG
	S1fo43U6iG0chbRSMgGSUzBK+XTEKZWMTrJU8r3VwsKR1HcAPOd1IDIHXpZYMWUKGpKrvavmFfl
	qIsmhtSDmVR9CeALtIJGFuEwoDwLFb1sHEBq2TN+jv0GTm3qu299/w1YpRtdx3EExmXP+DXMR66
	MYf6On9nr1YZGiP8IqpbeWgr4U30WvEGhF0xfcas2hUslRDUzzCJ8D+D5rBAgx9oK1MF2uDp4n4
	KuM4vsNmgqZyPvjrnRMaMRAlpMqhSjXa+wo3i/CQeP9zZxH8qpvn2FwF2wZS+AXdBVQIZAF3SIj
	Iw/QwOS+LtQAK4L8utQl0l6GtjYlW+vbEShswLg1hdKoJxe0OdnJoya4JG+XhRA==
X-Received: by 2002:a05:600c:1987:b0:4bb:bf7e:e264 with SMTP id 5b1f17b1804b1-4bd92ce1b75mr38550975e9.2.1797413611744;
        Wed, 16 Dec 2026 01:33:31 -0800 (PST)
Received: from thomas-precision3591.paris.inria.fr (wifi-pro-83-006.paris.inria.fr. [128.93.83.6])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm296278925e9.4.2026.12.16.01.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:33:31 -0800 (PST)
From: Thomas Fourier <fourier.thomas@gmail.com>
To: 
Cc: Thomas Fourier <fourier.thomas@gmail.com>,
	Andreas Noever <andreas.noever@gmail.com>,
	Mika Westerberg <westeri@kernel.org>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org (open list:THUNDERBOLT DRIVER)
Subject: [PATCH] thunderbolt: ctl: drop RX frames larger than the frame buffer
Date: Wed, 16 Dec 2026 10:31:22 +0100
Message-ID: <20261216093125.163401-2-fourier.thomas@gmail.com>
X-Mailer: git-send-email 2.53.0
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

tb_ctl_rx_callback() trusts frame->size, and uses that reported length.
A buggy or malicious NHI can report a size greater than TB_FRAME_SIZE
making tb_crc() and the checksum check read past the buffer, and
be32_to_cpu_array() byte-swap (write) past the end of the dma_pool
buffer.

Drop frames larger than TB_FRAME_SIZE.

Fixes: f25bf6fcb1a8 ("thunderbolt: Add control channel interface")
Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
---
 drivers/thunderbolt/ctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/thunderbolt/ctl.c b/drivers/thunderbolt/ctl.c
index 965988b18608..a766541d4125 100644
--- a/drivers/thunderbolt/ctl.c
+++ b/drivers/thunderbolt/ctl.c
@@ -455,7 +455,8 @@ static void tb_ctl_rx_callback(struct tb_ring *ring, struct ring_frame *frame,
 			 * ctl->rx_packets.
 			 */
 
-	if (frame->size < 4 || frame->size % 4 != 0) {
+	if (frame->size < 4 || frame->size % 4 != 0 ||
+	    frame->size > TB_FRAME_SIZE) {
 		tb_ctl_err(pkg->ctl, "RX: invalid size %#x, dropping packet\n",
 			   frame->size);
 		goto rx;
-- 
2.53.0

