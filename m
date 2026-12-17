Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535803;
	b=2iZAbvnZD9cj1R41fWWFjhW1z1ShEgmb/dko1QYX/vD5GLXdmmE3JFqGZPNs8KLhB2sp
	 1hKGI4onchalODW1ggUYOXAi4f76Qb9E9y9rz9OtKJqiwW/RiYWL8U+vT6yYGSpUS58nJ
	 O1S/hCvX2G3DTlG6lOQg8hQZ1qjD3PzJlPCiPwpeV/8/zakVOAfkCGe6Yyh766VpguIUf
	 xZA9lARPbp6Dl05lpR8BOjyjE3iClZlxi8b6ojtz9uhQqvxrbPF15WORsaR0EOhBUMrCB
	 7J0LccAjeiriIbvZIyLXmzt7zWVrsIPjYs9Rh3tuPX2gss+HpAIGesyVr156Z92ppPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
	b=dwiO7SWa1EBg7Kp+tEBQFHNSJbTHrRdeZ7nw20xhfCulUzjQX8iNBZdEH8cxHOPRtjJO
	 pegetlmi2YVzPdagg51U28sgZn75MweKIruFJAHBcm6IkdIJTOYhkBz2qB7azzK+sBy+a
	 1Z+emcKi7ewQJ/BYXhhTK+KrkQ3CqmnAHcecQXoCbJHV9AhtWczpceJ6eXRP2dKKw7pWZ
	 G5DbeeHEuoUPbkFcUBcq5Hm9M1oKFxJR5jJpyqqrCDt5AObPoliy2AHkqNl87Hw++Fojp
	 WRlrSb0zaQhsfIbs0fB2TUu6TQ12n5mrfy9kmkOuV/e4CYFR/MHANYn2HoxT8yRL8mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A688E606A684
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 19:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A688E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olLeC89T
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559e9bf774so162352766b.2
        for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 11:30:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797535799; x=1798140599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=olLeC89Tn7d6rXGkqpmPZld43iqRa8wKNKB7HEsKNruFrpq5aFj71GgaaRkDFSlwf3
         Hvwbkfp98DgJU7e6bIFxl0nkOZgIF4GnFKLfnYiUjS6QVtmXdzOpMmBJsIWuTWtNzTXO
         zYNS+tA50bJpQjUYlVuNYuMCEl2CS08PFvPr2CRTNHELhgQX+G5d2gV002Ob9cfyacot
         ou1yMRQcmJguRlRHsuSvDLjFNGuvjgN9uo7DSgCyqXZltrQSzo0N/rvw88dgDHjnN8P0
         HNt+g4Y3SPiRFXDrMWz8FxtL1W/epmn3fgMVTPNk2YFCfVx7cCH9ooU1nhuYMuJurQLg
         oAMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535799; x=1798140599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kZfuq7u5LKm35IwPjHDE38OFnX4nNLokQEkgUdtbhWw=;
        b=xxJTv1ocu/oUV86KaeBoUgj4sYTYp0yh7fhiSFzPuzwcfmuvd7ckfXYwyc/tkPl1Xo
         plx75VWw+0gj5YKjItMZ1TN0N5M+fcTwiHXctzufl4yUbU5dqYESIzkMRv/fjbCZgayi
         RbHPJqOOIt+QafehZtVRi4UQA2351YadN2obU5+w8xKxZ34ZYLNN/a5NwPhEcB6flqlV
         YaFvuB8F2K3YiWAfuvnd/R9eNBmQeaRjmvgQM26s6GIVHvhl/d+RDzr2GfOFxC7dGdyw
         qeFSO9e7yiEeXQ0VtOD/55ZEi5Luc6dLIbbFFXvLaemt50Ith+vUkTL1kUc9ZFh+g9z1
         gAcQ==
X-Forwarded-Encrypted: i=1; AL+hErE1vblAj9zQ6atx/PBzoK2rFicnJs2AV5j0C7vqQsD0dB4ESByfrly2+tX+y8o1T6acLw+b6YcfiGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtbbkpygnyhCHhbnoaWFsPRB7Vg1550lYApXCgnKqp+yt9gPWE
	1GdYjlzWV6vLPgWVaJy/ARFZr5tVRcEuv5pKNTekNh5V+4/QgF9F/IBy
X-Gm-Gg: AZFdTZc7q2Wv8x4W42ibXaX6mMMGdI4b0feXEbE0TiDzErAj/SLo/C0QmxnXto65w+W
	7yvbD6l2NBoLh05FHZT9nW6vVyT+tjulaQL3g2Cw39eCaICnnH/2lZRCpOkFZZDM/DqcVKcAnCI
	APJwXtx38gbIXH71/oQd1WX2Bqpxu420KPfsj6fYX2uxzT8bV2abvvMMOBTIHh5Flyk4NJjluLj
	cK+kiyYyJ8rBuikRUXYxSQ5m7oaf/EPUfmAS/Glvszbvc4HCpbeBmkT8Jvkl3zZLvvL7Zdc+f+0
	i0ckw3yF3PM9ZLAyHgevT4bunG9s5T59qfWhq6wLVSpzoo88VeJ0T/B4QtVXQynvZPtSo9shEVX
	7Hxmemoro18e8iZW4apX8oCnQbQQ51aSAq7+QpEdEOo7xdFsSswgTWur62GHxh6UYQTtBiMWjYy
	HFZUH002f8jwIQOcd2PjWvWfan3YXNoEi2yDks+W1yi8jRocbd8ifR32Le1Rz1KGEZz13waobWP
	xl+KW1GxlkjDMBZUTLjeXmnj7nao+TdfygbSsk2O6TR1Rdt6IIFT5SdZiB/D4lqUYpxgIKJaaZ5
	h3YN9/MhCoJK3Jnp5odhIbO9i6WsjXccWknRXyNUXD3/QiHJB9nHIXYsrgOAUExfgUCGad2F/vm
	044bUYcXPojEI4kNpolVTuDRDlaclsHqjhiNhYCpEdfHgekXZbVPQwRtBQhWgHw==
X-Received: by 2002:a17:906:4fd3:b0:c50:8ff9:4f40 with SMTP id a640c23a62f3a-c56a3569ed2mr208982566b.11.1797535798614;
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
Received: from devuan.lan ([46.8.7.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3276060a12.21.2026.12.17.11.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:29:58 -0800 (PST)
From: Herman Semenoff <germanaizek0@gmail.com>
X-Google-Original-From: Herman Semenoff <GermanAizek@yandex.ru>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	"Chester A . Unal" <chester.a.unal@arinc9.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	linux-usb@vger.kernel.org,
	linux-mips@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Herman Semenoff <GermanAizek@yandex.ru>
Subject: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read when clearing EHB
Date: Thu, 17 Dec 2026 22:30:25 +0300
Message-ID: <20261217193026.24565-2-GermanAizek@yandex.ru>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217193026.24565-1-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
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

In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
is currently performed unconditionally at function entry. However, when
clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) ==
(deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
immediately overwritten before writing ERDP.

Skip reading ERDP when clear_ehb is true, avoiding two redundant
uncached MMIO reads on every xHCI interrupt handler exit.

Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
imod-interval-ns=0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
  - Raw sequential read (256 MiB, bs=1M): 107.07 -> 111.87 MB/s
  - Direct file read (64 MiB, bs=64k):    92.21 -> 98.13 MB/s
  - Direct file read (16 MiB, bs=4k):     12.51 -> 13.39 MB/s
  - Direct file write (64 MiB, bs=64k):   17.52 -> 18.54 MB/s

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
---
 drivers/usb/host/xhci-ring.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index ec278a9f9540..3313104ef5ca 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3048,7 +3048,6 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	u64 temp_64;
 	dma_addr_t deq;
 
-	temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
 	deq = xhci_trb_virt_to_dma(ir->event_ring->deq_seg,
 				   ir->event_ring->dequeue);
 	if (deq == 0)
@@ -3057,8 +3056,11 @@ void xhci_update_erst_dequeue(struct xhci_hcd *xhci,
 	 * Per 4.9.4, Software writes to the ERDP register shall always advance
 	 * the Event Ring Dequeue Pointer value.
 	 */
-	if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK) && !clear_ehb)
-		return;
+	if (!clear_ehb) {
+		temp_64 = xhci_read_64(xhci, &ir->ir_set->erst_dequeue);
+		if ((temp_64 & ERST_PTR_MASK) == (deq & ERST_PTR_MASK))
+			return;
+	}
 
 	/* Update HC event ring dequeue pointer */
 	temp_64 = ir->event_ring->deq_seg->num & ERST_DESI_MASK;
-- 
2.55.0

