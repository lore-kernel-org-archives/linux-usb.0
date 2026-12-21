Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875722;
	b=lNi2hvGPY+2yMPQ5afJP/uquHmNJhZ0JzLiu9+pg2260Z6Oc83j7Y1tI//kfFpIKEorj
	 11rtzt8LmzLZ7fuDJk9gPAI/DrzvBzrASmE3KsqV5LB367aqPJw8kE4XcLPVSBezWSqW/
	 mMuzQVELphWrc2l/B6Xvqx8t1pobY6QmdQIQiD6LJAd6Wt1t+A0PUCMkMiQeG3jlhj3Zy
	 2VsLsZe4MLHkMXKvgXzqC/45vpoP8CAtHKqfPkogJaAGK1EnZP5QwkxJVY/EsT2dZRLFg
	 VLnl2bI6DcSYKNZVV5RB/Z9mOJ4QNOIsxhh5xBTsKzw42xvK25SkbDxw1nwLPcB6FrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875722;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4Qr95rJ2kmVHqGTjtUhUe1yQLmOIFvLiMy5dqopObfg=;
	b=vVJv34pWaDP6pQMLZsOg4dxpWcR/zVXybwUADosJPhrrSSYyMCkVCTqIaUKLOZW4BC7Z
	 O9t7r+Xc9unRlKsMzgL84TM4dmC69PQuGBT+sTS+XWUGO7RTIpCw6f0IXKMdeLvLNhHAN
	 S3JoNarZsIWiNeVqYI+pqWlvUNWLHe61PdKPaT2jWRZxgYUv+Cd/XG16/vQFpR5rNbS6x
	 WyFhBcfb7tRLXjaVXpmvsW/6zCpM3KivTiYjZQzFkYGQY8RilMBF6tIEzyvAwfDP1RyZd
	 kbLqQj6x7Y1cMvB13diDV1p8ugBaXOw4pv9JkMJLIYrIaLL8zQY4iqHJ4VufQY+MWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="QYc/BIT4";
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6116E606A6B5;
	Mon, 21 Dec 2026 17:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6116E606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=QYc/BIT4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=4Qr95rJ2kmVHqGTjtUhUe1yQLmOIFvLiMy5dqopObfg=;
	b=QYc/BIT430chhqZOEQcOr8uFg7CZ08gOANtW4bBY2NEXei1Q2FPU0sZdvGTzLV
	2X0b+4X0ql7S67OyQui9wRUIvutfEanbMXMTewEERZQbNxK1vrXa6pI0j8qciCzX
	Id94NrOXpgY91CiqH1nAFV6XlsNu4jIbklGObJJdgUi9k=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXzBcFaClr_JeLAA--.29780S2;
	Tue, 22 Dec 2026 01:55:17 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.96.153])
	by mtasvr (Coremail) with SMTP id _____wCHcuoDaClrzXUyAQ--.49515S2;
	Tue, 22 Dec 2026 01:55:16 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [BUG] usb: renesas_usbhs: deadlock and atomic-context
 dmaengine_terminate_sync() in usbhs_pkt_pop()
Date: Tue, 22 Dec 2026 01:55:16 +0800
Message-ID: <179787571613.243262.2098244453874417388@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgDXzBcFaClr_JeLAA--.29780S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxXryDXF18ur45WFWktr18Zrb_yoWrWFyfpr
	93JasrAw1vqr1qgFW7Wr1UZ34rGr4rGrW7Aws7Ga1rXFyFy3W8Zr40qr4FvFW3A3srJwn0
	9w1ktF4ruFnrCrDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvlb7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j6F4UM28EF7xvwVC2
	z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62
	xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc804VCY07AIYIkI8VC2zVCF
	FI0UMc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VCjz48v1sIEY20_GF4lYx0Ec7CjxVAajc
	xG14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl
	42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJV
	W8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF
	1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6x
	IIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvE
	x4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvj
	DU0xZFpf9x07jGCJQUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGspRmUDlAAAsy

Hi,

During source inspection of Linux v7.4-rc4 (7cd8495c0f16), I noticed a
deadlock and sleeping-in-atomic bug in the renesas_usbhs driver when
usbhs_pkt_pop() terminates an active DMA transfer with
dmaengine_terminate_sync().

I am sending this as a bug report rather than a patch because simply
dropping priv->lock or switching back to dmaengine_terminate_async()
would either still run in atomic/hard-IRQ context or reintroduce a
use-after-free against usbhsf_dma_complete().

1. Deadlock and atomic-context hazard in usbhs_pkt_pop()
---------------------------------------------------------
In drivers/usb/renesas_usbhs/fifo.c:106, usbhs_pkt_pop() acquires
priv->lock via usbhs_lock(priv, flags) (spin_lock_irqsave) and calls
dmaengine_terminate_sync(chan) at line 126:

  usbhs_pkt_pop() (drivers/usb/renesas_usbhs/fifo.c:106)
  -> usbhs_lock(priv, flags) (fifo.c:113)
  -> dmaengine_terminate_sync(chan) (fifo.c:126)

Meanwhile, the DMA completion callback usbhsf_dma_complete()
(drivers/usb/renesas_usbhs/fifo.c:1376) calls usbhsf_pkt_handler()
(fifo.c:1386), which acquires priv->lock via usbhs_lock(priv, flags)
(fifo.c:167).  If a DMA callback is running or pending synchronization
during dmaengine_terminate_sync(), it blocks on priv->lock held by
usbhs_pkt_pop(), causing a deadlock.

In addition, dmaengine_terminate_sync() may sleep and cannot safely be
called from any of usbhs_pkt_pop()'s callers even if priv->lock were
dropped around it:

  - Gadget dequeue / disable:
    usbhsg_ep_dequeue() (drivers/usb/renesas_usbhs/mod_gadget.c:701)
    and usbhsg_ep_disable() (mod_gadget.c:636) hold
    spin_lock_irqsave(&uep->lock, flags) across usbhs_pkt_pop()
    (mod_gadget.c:711, :562).
  - Host URB dequeue:
    usbhsh_urb_dequeue() (drivers/usb/renesas_usbhs/mod_host.c:1038)
    calls usbhs_pkt_pop() (mod_host.c:1047) from USB core .urb_dequeue,
    which may be invoked in atomic context.
  - Host detach interrupt:
    usbhs_interrupt() (drivers/usb/renesas_usbhs/mod.c:228) is a hard
    IRQ handler that calls irq_dtch (mod.c:290) -> usbhsh_irq_dtch()
    (mod_host.c:1345) -> usbhsh_queue_force_pop_all() (mod_host.c:1372)
    -> usbhsh_queue_force_pop() -> usbhs_pkt_pop() (mod_host.c:715).

2. Why a simple change is unsafe
--------------------------------
Commit b26fa800c537 ("usb: renesas_usbhs: use proper DMAENGINE API for
termination") replaced dmaengine_terminate_all() with
dmaengine_terminate_sync() specifically because the driver lacks
synchronization for async DMA termination.

Switching back to dmaengine_terminate_async() without synchronizing
with in-flight callbacks would leave a use-after-free: right after
usbhs_pkt_pop() returns, usbhsg_ep_dequeue() / usbhsg_pipe_disable()
call usbhsg_queue_pop() (mod_gadget.c:717, :566) and
usbhsh_urb_dequeue() / usbhsh_queue_force_pop() call
usbhsh_queue_done() (mod_host.c:1048, :724), giving back or freeing
the request/pkt while usbhsf_dma_complete() may still access pkt->pipe
and write pkt->dma_result (fifo.c:1380, :1385) before taking priv->lock.

3. Possible fix directions
--------------------------
1) Use dmaengine_terminate_async(chan) inside usbhs_pkt_pop() and defer
   DMA unmap / request giveback / pkt freeing to a workqueue (or helper
   that calls dmaengine_synchronize(chan) outside spinlocks) before
   completing the request, or gate usbhsf_dma_complete() with a
   refcounted/in-flight state tracked per channel or packet.
2) Alternatively, move usbhsf_dma_complete() synchronization and host
   detach cleanup out of hard IRQ and spinlock-held contexts, though
   usbhsg_ep_dequeue() and usbhsh_urb_dequeue() still require
   non-sleeping cancellation semantics.

I have not reproduced this on hardware; it was found by code inspection
against v7.4-rc4.  Maintainer guidance on the preferred synchronization
design would be appreciated.

Thanks.

