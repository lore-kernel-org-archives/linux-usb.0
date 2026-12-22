Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922418;
	b=4rOoy1DV8RRuFj6e+hl3JSQbS6NaAjHR6nJmDdy1GsDoifYp4Nh98xRhGm5j1ebHMERq
	 z/wBTHO80/5Jo0OeMB8fOfNQMNOR4z1C0fEIP73C2g7DOFGp7XkrCEuEmd53k34UKr0bW
	 YkEmKfVTJac6qF5FZGBaTvo2GApUl83YACH03GWcDs2gGabyghTFobVi/cPQbxWEiB2OZ
	 ciqDlQtqyEX3VHtc4B3mMQNNzJQE9l86G97UUq/VFZoWz4DrBCn9J1a0b+2iFItvSRMkX
	 obukJ2vutf98xTd331DqaFY/LT2ONubQZPEaSQqqAl4oqwDkGXtoVZIPEaXvCirdZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922418;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=BO+BoIFfJz+oYFSKJh+AT31h3hgM32VTiCFMRicNR/0=;
	b=oikdP5GdmxnOBjEs3Jedvm9sXz+TFNT5ux7ZDK/pJgspqYQf0J34pPslbigEj3REAUQC
	 VsrADCAPtTATwBsjg125pbJHe9oMgGyUthn2vtBi3Ko2zYL4WHuDsCOh7O+dV2RHYBTHz
	 N4noSWDtC+sr6nf9JgYZDKlqfWfsxdw0ttFDBDHeVxmrUiys70eSR9YDwdZBxhsdbDtZP
	 QcAxvQIzWj4n3lcU6Vb/L/eb5MkEOLOBEPTgCVN8fB0pMYWYc5ZRdq/dva/SVdcVXNOpZ
	 YqNym2zdX7D7xk4iYGzyBfLy1axIgVtOc0/FHSqXUZRgt2l7J+hucLPVEKieWn3MW5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mRsRU4PL;
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E4379606A31A;
	Tue, 22 Dec 2026 06:53:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4379606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=mRsRU4PL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=BO+BoIFfJz+oYFSKJh+AT
	31h3hgM32VTiCFMRicNR/0=; b=mRsRU4PLvqwvpZprC+RGo7QpQp8kleQxy6wxR
	0Qf7OZ5mlQPfv9/qbiPnmML7qAjp32dcmQ1nDBFF/Wps/6z4XC1jvSy4eMjqBvG/
	CPPqdL8yNO+vFpblMN9JmBLTYybFxkYRQbKPrHrxIaqFxGby5IVjqPzZGL+M9Ndt
	zn5ugs=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgD36xZpHiprIGqMAA--.54539S2;
	Tue, 22 Dec 2026 14:53:29 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S12;
	Tue, 22 Dec 2026 14:53:29 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] usb: misc: uss720: release asynclock before unlinking URBs
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231622.288180.12695664051143732518@whu.edu.cn>
In-Reply-To: <179789966362.243262.3902460585785971597@whu.edu.cn>
References: <179789966362.243262.3902460585785971597@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgD36xZpHiprIGqMAA--.54539S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7uFyrGr15uw4kAw1kuw45Jrb_yoW8WF43pr
	W3W34jyF1UAF4IgFs7Ar4DCr18ZayfGrs8JF1rW3y3Ar90q3WDtF1Fqr1UZa98CFn7Cr9r
	J34vqFs5Ja1DCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUkSb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1lnxkEFVAIw2
	0F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I2
	7wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E74AGY7Cv6cx26r4xMcvjeVCFs4IE7xkEbV
	WUJVW8JwACjcxG0xvEwIxGrwCY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8E
	rcxFaVAv8VW8CwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVW7JVWDJwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMI
	IF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8Jr0_Cr1UMIIF0xvE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUjnYwUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUJCGspRmUg6wAAsv

Hi Greg,

Please ignore and drop this v1 patch; I am withdrawing it after catching
two lifetime/race issues in the proposed fix:

1. In submit_async_request(), rq is added to priv->asynclist before
   usb_submit_urb(), and if usb_submit_urb() fails it calls
   destroy_async(&rq->ref_count) directly instead of releasing its
   references via kref_put().  Taking a reference with
   kref_get_unless_zero() in kill_all_async_requests_priv() therefore
   does not prevent destroy_async() from freeing rq/rq->urb and
   unlinking rq->asynclist concurrently, leading to use-after-free and
   corruption of the local killed list.
2. Detaching rq from priv->asynclist before usb_submit_urb() completes
   can cause usb_unlink_urb() to return -EIDRM and orphan an active URB
   from later timeouts or uss720_disconnect(), and draining
   priv->asynclist into a local list also allows a concurrent
   uss720_disconnect() to return while URBs are still being unlinked.

The underlying self-deadlock on priv->asynclock (calling
usb_unlink_urb() under spin_lock_irqsave(&priv->asynclock) when
completion runs synchronously into async_complete() -> destroy_async()
-> spin_lock_irqsave(&priv->asynclock)) still exists in v7.4-rc4, as
does the direct destroy_async() call in submit_async_request().
However, fixing both cleanly likely warrants converting the driver's
in-flight URB tracking to struct usb_anchor (or refactoring the kref
lifecycle), which I cannot safely validate without USS720 hardware.

Leaving this as a bug report for now; apologies for the noisy v1 patch.

Best regards,
Keqin Zhang

