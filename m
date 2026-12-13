Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797164234;
	b=Zb9w64oJ6Ru6tfz9xezw8Jg828uowdjvTkrN97yUsjjqZ4fLxt/BZUVr64TntLez/ifM
	 gOxDCvxYFjkRySDbsLxgn9cT/eBCib8PCJiW++Bfmdv4M9t8oSfEZn5q7GGYAJtadwa/Q
	 Jzf34hjAh6ZVmwlDM7HgSBZNUcX8Bxj5DItytbLuKCUtiIskeW8eYQxOxNt/KRdEAmx8L
	 fLEzRglacFifFPczscWwKII46m8NpIijt5YeJt0dEAv2rOrcb/P74KY+HhxLTY2iGkgq+
	 8yjSSUeBDglJ82bdkcBtGwU8oYAp+myrkvPPuZrf8B60nhO5xVGr+lVN+hUNJ/7q5Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797164234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
	b=wLSB9kDca8l4im+ox9U/ay6sIP9NTZRpA6hTpyNIbmLyxSRc0ZnTQuwLJilxFWBBxeZJ
	 1YN4i1MOkE7j3t0lv/Pgm4XxQpkILxx8i5GeETYMZ0iy21ZfFArFlM3h/GOl+5/Bdkuss
	 8Pff0ktPWp3g/5VgS8zu1qbk5fNPuzAK4R5hZa7xwckSWP2S090E012gwx1XOBCy9bleo
	 SRYu0KA6JRRLw0yhH+E84IXIffGa/8qe9DFkbvoh3pUMPZW5eu3wVLiK428dS8cCpuFc7
	 r2dNlk2jBBiWCawvgjLGZaEZAHtJ/hHS8qrowWQmWCRrnzuippkIrvQrf0pnA1lX1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVKOdT+s;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA07606A327
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA07606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eVKOdT+s
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389abda70cbso3114940eec.0
        for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 04:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797164233; x=1797769033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
        b=eVKOdT+s44+SSJsMtJtfo5pcr7fE3CZPffaezLrdUO/C6cPaE1H2tHsRBv+tp5/cVu
         r4tIQEJZkpTk1CGQ9LGx3IPRrtGibnI06St7YLyotBm2bdv/TxC3hKifTNcm6PZaYTC2
         CJKfefbs0iOjHcVSR/NQFYekgiW6MXFgeNbIM4E/dJ5sDK8+TWTbM3NW00GtbIrMVsPM
         ulQBG42GRW9qIgksdPuX29vvxl1j242zh4kwpOtQlVpz2oO8cSS7y/1PY6VO1QYHEcIF
         23ILPX/Vjb4iraA5nJtG1vbr7esl9NH17jm2plPW6b5tK+eYWMCewCYxwflOh3wDkMWA
         xCoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797164233; x=1797769033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q6Wat4kozzi4VNKwikaapG/o9ILc7D+uUe0ik8CBK9A=;
        b=H7J7mKMguOs1Bj1tTMABM9UbsWEeIUd+xLJb0N2QmS91rRFaLdiod01RVPxD5aditv
         JRz9QWjM2RHAX7424K/Y/F97yE34OgoL9N6eeEKlTu00E7koesUM7mehmQjumUYVXXp6
         a0xwCd9PTAtesdrjg69J38B13IWBYq9gBfGwKjyGvmdsdFlcFSVzefv6i4n/DsYRO4pf
         gOnbtk3NL4glJRgkp3vkAZh5PpWsiYen8PcuXp8QoggRFOKGfOMdlBt6KmFO1kC49b5r
         RsoTqtjvTYGySkzQhRWGGIVJb4hx4YCa8Llg0bQQMz9I4HuZkq/20ApW0DsAcrnd/d7u
         u7Yg==
X-Gm-Message-State: AB4q+uEtH22kNGfgj5CS/c3dUiMn/eknZyonDru1NaJuF359zheyIN4E
	E2nPkWbW6nFg6N6lO66ohMxbe5xRufSozkpSuF72J41QXeRX0nY2NYXO
X-Gm-Gg: AZFdTZchDu9njR3dGze2fqZHlYvIeB4DidgQK7iA7MIZ/deP4iZs1ltEZcoASWwL7+/
	eyzrpKraEbnFEFTGI3/ReTTifCPB3WEOzq2ncMFaXP02jwROQgv7oylIAn8FfkLa8LCZ641Hnlm
	CJvJJ5otD/f1fXoqTIXcoTq3t0BBVKbBgY2SAKa5DuJGOWrNYw6KNBcelcNHwcG2BKWyvWmFFGv
	NWAjgQ6eEILuvl2+j73QaExk57saOUVD5MdignWM9YlVMlaHKeOtHYouLio2TGzn9BP5CK8zKDT
	4AID2LKHvP7AiNQ1Fh1B6hf4D8nuI0lA/4mOIreD0vJAeUhbBrifu1al0SECsaCXkuzpmHwN1zq
	i1uooEEcKxtM/oXxqMVlFZTQVXWhB6/iMQAvKeWBo01iRtOoAnQojw7ltq2sdk07esKu26cdgBg
	KGt9/q9xryhpaqo4D33RepFLbMYJM51TS7csvfzebfWT5rl3Mr0pwPaOpZMbusO3Y876OAHH/QC
	rHQdrhdjVnmWe7uyxkeF86A960xEI4hUd+qPJec9J4erR7hG1+POoMBayKXsDOIQdQgwhCYl/dN
	gKkWhPhsIlr2HSgDUVX975cZAV+xQYXGOCvnL25YKPiil9HtoL/iNpNehEvhNhXGgQ==
X-Received: by 2002:a05:7300:a284:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-389f6370562mr4509210eec.13.1797164232809;
        Sun, 13 Dec 2026 04:17:12 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm17299630eec.9.2026.12.13.04.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:17:12 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	hansg@kernel.org,
	sakari.ailus@linux.intel.com,
	antti.laakso@linux.intel.com,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: misc: usbio: check the control reply length against the received data
Date: Sun, 13 Dec 2026 12:16:29 +0000
Message-ID: <20261213121629.415179-3-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213121629.415179-1-vineet789thakran@gmail.com>
References: <20261213121629.415179-1-vineet789thakran@gmail.com>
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

usbio_ctrl_msg() checks that a control IN reply contains at least the
packet header and that the payload length the device reports in the
header fits in the caller's buffer, but not that the device actually
sent that much payload. A device that reports a longer payload than it
sent makes usbio_ctrl_msg() copy the stale contents of ctrlbuf, which
still holds the request that was just sent, to the caller as if it were
reply data.

usbio_bulk_msg() already rejects such a reply. Do the same for control
transfers.

Fixes: 121a0f839dbb ("usb: misc: Add Intel USBIO bridge driver")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Tested in QEMU (arm64) with dummy_hcd and a raw-gadget device that
    answers PROTVER with a header claiming one byte of payload but sends
    only the header: probe succeeds before this patch and fails with
    -EPROTO with it. A device that sends the payload still probes.

 drivers/usb/misc/usbio.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/misc/usbio.c b/drivers/usb/misc/usbio.c
index ca3ec1473253a..383bb2f7e2266 100644
--- a/drivers/usb/misc/usbio.c
+++ b/drivers/usb/misc/usbio.c
@@ -202,6 +202,10 @@ static int usbio_ctrl_msg(struct usbio_device *usbio, u8 type, u8 cmd,
 	if (ibuf_len < cpkt->len)
 		return -ENOSPC;
 
+	/* The device must not claim more payload than it actually sent. */
+	if (cpkt->len > ret - sizeof(*cpkt))
+		return -EPROTO;
+
 	memcpy(ibuf, cpkt->data, cpkt->len);
 
 	return cpkt->len;
-- 
2.43.0

