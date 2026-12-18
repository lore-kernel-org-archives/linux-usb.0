Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615227;
	b=JPnCQFXPuqr5bzKZ+Wv8dfV4TPOxYwp4sJeSOG4m05RR1uTYvXEZ4cr0hlHVEbWQphYt
	 sF6qzDbeBtp+CLIS+mUDO9c7lcIjBtq3BgnIqQPjhmwcKyRUdGgT/vLrLHFVzp1gHKWX9
	 NxlwDhf84OqFU5btSDtgvYa5Z4Q7dZMB7P9BYfQ9kNcRxvIDF6UKeIXLkroTuIlXgPXjy
	 RR3CuZhkICBa3aBMl2bMqFoKZozOHkUBUOQY0kplfVNjE77V4yjmEab1ZCNoRN5A3ZK+D
	 6gN5AyhD2j2SNMpblKulbFGD0F1QpHzipW/SAfwK2+NVtK5Yo3qijWiHP/2CLHNDB/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
	b=j1OumA/8hEvi9qbVBN+xdE1rdtfKsjkKdtzUlGj3tMRow4eYYT6CL9gnsxDwqzHVBN0K
	 el6E/B1e9XbaZpvUTiXmf0hJtCvYBABk+tkAx1fQ5pxMX+dyzUQxEK9Q4pF5i8yMw/Vbc
	 Ws2zB4dIw76Mntkw86ojybzHo6dic2qcC0D1PgTtGiIyC39aKgIDuh7ym/HsrK+zGQ6o3
	 QIcQHq4sLtuJruJJrts7JonFuLGbLeCUibVn6hKEGbFSHdjbtAz9CTPaIVS01Wa6FNhDW
	 XF7MPQGxkTBXyLk2TbkGMtAsp7A8hf9hZKQAEyFiDYLnsLnbV8TxKwt9A/RSYbUOWiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfUFtYOo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012F6606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 17:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012F6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pfUFtYOo
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c530a7692bcso320900966b.2
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 09:33:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797615225; cv=none;
        d=google.com; s=arc-20260327;
        b=aafA747yU/Bzm+IijQzEsaLW+67Cnboxg/Ouwv1QPsGUnBYe7wgCYRJcqI/YcWzbIq
         nnghIoxIIAfavCL9BZZiCsEUyTgeVwUdbiBThUVdRo1OJJuydgYEjpzE9uOhbMPj9ra3
         y5uK4+nwbsrQILvsM/QLeZ/2l2yKVLpdSpUHEO00orrDMuY9eqGAXUrVH0f2dmMErISL
         txbcL3r4AJmZm0fw00xyxDKFCtXj8DCly+3BKjownUXE5dQo7nzn1dAINNr+8HSr36ux
         jaGXwLJBUQBDy8UdNl+h0IQAKtSqc0tnico6SGCMuD9+HBRNag8koHVafgunnOiTpKdV
         u6vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        fh=U5QXQyfvTzzD+3ow+YrMZFvaYcF3hTWQOmNYnK3ivSg=;
        b=CUUFjbmvC7fXv+ZhQ3D+4MUQBFqK0n8MigfKoBvuTiUmQfoi//QX7VAnnAEik1Bp0E
         8m0rNJ5vELPDKG+YYafllb1TsbjzUvwX953fTRa6uVtCY6GJKlDmfzWajsGdA0rxkZY+
         8E3zEW1PnC/q8xpqWzXyiF+h9X2ixZGHbEv4HrQXO52I2NbAgupR2wEDrIVT14bEi60V
         xKuW0EFPBC2xo16nV6ouTxlV80x6KGJB2k4baKXIGT6VrcWNsgwV0xLiIRh1CQc0Gfr4
         iK0FvpYqCQXAihrZ0fReO+8z84lOUaaFIFgC8u3UKm88hdRV4q22szz9Qapj2qmBhboh
         MeMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797615225; x=1798220025; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=pfUFtYOoTJFxPe3jjBTCoaIQ1tKit7SX83MiicBnDGRJzm707P1dk7Tik6gZwtnFce
         ybTZ9/25/541oTaycolrlffAjKOvoDPTQMvoXUku/D4pZcKWeAU4Q0D/4F3wuYeNM/2Y
         SY8rjT5+aTJyMNmT35k13EnK9F1bn/WMoC0XBYN2hpR/ufgjPdrQzgXr4uDhO+8DHv0V
         tZxyppBfC27gqDcLv0uUOAmc4DQcxlLvHLnYQv3INrmu5XwzDAFjEHG8QK620Who6xCL
         Rg3cb7rZa3Bm7ATGgsG3ikn+lJg9BFhdBXHZLSKWDxSZXTZEgX2hDiSoS55ustMcm3OA
         3boA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615225; x=1798220025;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GLF6Y9RlT79x4XCHBTLDXPuGS5M2cgNNX/qQ0NE3F3A=;
        b=h5KWL00+ilk2MoTkfYNGSY2VadBrKZycFBNMsNpboH7dkdMatB/IQv1hgH1WfW/+tA
         C8ddvfAEGn3Op0Nq2ArcWjIPBVoUWUT1Y3CI89KQjlfb1a2rW+F5RdgWOZnT+9YF9vfo
         /ssjEQPci/VZXUGg799oRt0NdHg1T7I4deb/QjSjuUTaE6Bk/UoGRZ/NWL/IOOGoJOhW
         rWnpoN9fg4fmyoup4nGbs1AdIExvctuq0L3GcyadibvxXC8a5G/NnvIVKVZzRvm2QRk0
         2QpuxIpryPb2E72V5UGKTxpDYLAXIiNKUtvteWSAJFEBMYal8rKVXvaqt/yMLFTGXMuJ
         DXeg==
X-Gm-Message-State: AB4q+uFybYZde1qpTUS2PtWmXHf4+iki75BFlGUcZGeEydgFX1u5rcLG
	geHITApIJdzCQvqZ6gCXwpz0GWNh2/d+O8Ntk0WhYsjAmJAPS3ANI1KY0sDqQFqv+mc09uHZgg/
	+9iun6JNs2qhxO3swyUcYTubAMBS1RMs=
X-Gm-Gg: AZFdTZf4jSWJbXGm1X0ktF/nNqAwekWQorAdhOuA8jJqxSkerwSYq7ACm2TUG4ASg2l
	idIKZg/HBtmlAVeHl0eieL/4kVp2UkPiTZzBKeIS6B1gVyZFnTSkSfhH7k8we7d6qCCAS3zOEog
	HBkDlLfZWCVZqbq5/yOhPAlZRmmEoK8vO1TPClCSk4Fah7GoOhp/1AfJUnLSZWSrrvnGBVu/8hj
	rUDBq77rAdqOZe0KBNMdioWYGCw5dPZYmD/HgyW/sJZuzVjyw498ZcZwvXp7JBCapGQBa4wWjFn
	PKmVi8kScTJfCXuQosXvEUEOHVB5BPZ2JCINKvr9W1b4opaBs4M5KHaHZO1/s+4KLFpImlVyvlQ
	uJkmwTJHqGOmyF4cu5CjMGIBPsAeiFY0l5VtGKCiQynbQ+OicXo2ybnW34DIsZYWx3Sblbl+/M2
	OOisFxKiY2WxBE
X-Received: by 2002:a17:907:1611:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c56a36e00f7mr490712966b.16.1797615225167; Fri, 18 Dec 2026
 09:33:45 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Serhii Pylypchuk <sergiydjan@gmail.com>
Date: Fri, 18 Dec 2026 18:33:32 +0100
X-Gm-Features: Aa3M54rQzaiwO2-k-8Ssv5QBfck073uITRTr-y2FRf945uYHBKrm_HpAXNmc65A
Message-ID: <CAM6ZSYxGdWmjOnibMf6UyMrPq8oaiERO_zFPd0-L3YMA0k+Agg@mail.gmail.com>
Subject: [PATCH] drivers/usb/gadget/udc/fsl_qe_udc.c
To: Neill Kapron <nkapron@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

I hope this one is not a duplicate for you, the first one was rejected
(?) by being a non text only email.

ch9getstatus() allocates a USB request with GFP_KERNEL, which
qe_alloc_request() passes directly to kzalloc_obj().

However, ch9getstatus() runs in hard IRQ context with udc->lock held via
spin_lock_irqsave():

  qe_udc_irq()                     [registered via request_irq()]
    spin_lock_irqsave(&udc->lock, flags)
    -> rx_irq()
      -> qe_ep0_rx()
        -> ep0_setup_handle()
          -> setup_received_handle()
            -> ch9getstatus()
              -> qe_alloc_request(&ep->ep, GFP_KERNEL)

Allocating with GFP_KERNEL in hard IRQ context while holding a spinlock
can sleep and trigger a "sleeping function called from invalid context"
bug under memory pressure. The other IRQ-path allocations in this driver
already use GFP_ATOMIC.

Use GFP_ATOMIC instead of GFP_KERNEL.

Signed-off-by: Serhii Pylypchuk sergiydjan@gmail.com
---
Found via static analysis on mainline 93204efc9; not tested on hardware.
