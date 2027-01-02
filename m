Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798866928;
	b=vCwQpc8KDPzi91ty5p1xgSetrYhz/rZV464CrU5VBXjibuX3yqC+5kTTxWRsGXYaBzDI
	 m5nqxIIS7nI8WXXmmMyjwVkjoGjoq4lvnqYxpPkMXtA8pMqk4zXa6POq1hs0Jmv8OQnEZ
	 N3alxvAW96WziJEOZu5UZSh3lJvsQN9Xuku6ZHmHTPHITPW3naoff4mC3IeDEFtjAldIQ
	 EQ3Wre0XwPkSFfc7FAm/mOcT3tQYQ0FQAOXc1B5uPuGAeh+jcl6lsAN1ifQKViyJR9uzV
	 Q8GyPvKUBL2Gf9DxQclnvApZQYmNlNWF9IwTP+WgQsvnAxm9HWsa6crjvTpet6XlVwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798866928;
	h=DMARC-Filter:Received:From:To:Cc:Date:Message-ID:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:
	 X-CM-SenderInfo;
	bh=JW+BWtjWp7NrMZz1wakHZNnS+ctgMe0gyAUe8X591EY=;
	b=iHC4ork9RYQk5h6fV6rJf6fDwR6dLK/UsPvQkK0fNhdqrUmEWRZEgu6ZPquJQbtUhXzM
	 Aw2jMs8B+WfJswBmi8Cf9LZY+cN/yA7Me7IdY/LvT+Su9onUHCGR8KvFPuxfzSLFwKGbZ
	 ZzODWCHW+WuWmyHnd7ke9YKeztCkWpgqh/HTMZWRH1g4XgVJlQTJVO1Vf+ylDf9b95O0N
	 jEIBBlwASJUohQm+nw1r44Fz/G79AcWlmW7F/hPtxbVx5L3720BU0yvG9WFZAgt6S92sM
	 8BiFUC9Z3Rh2y6NLF2FaGG9lsTuJkAkDbtPMFXoAoV/HYdXcIDrVj4Ih11ZFEGWj69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D3D606A684;
	Sat,  2 Jan 2027 05:15:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01D3D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowABn8VzlhzhreE5nAQ--.11976S2;
	Sat, 02 Jan 2027 13:15:17 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 02 Jan 2027 13:15:17 +0800
Message-ID: <179886691768.2755348.12645812953926456486@otcaix.iscas.ac.cn>
In-Reply-To: <2027010157-fineness-trapdoor-177f@gregkh>
References: <179881814723.715276.8723031187317976496@otcaix.iscas.ac.cn>
 <2027010157-fineness-trapdoor-177f@gregkh>
Subject:
 Re: [PATCH] USB: core: add smp_mb__after_atomic() in usb_hcd_submit_urb()
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:rQCowABn8VzlhzhreE5nAQ--.11976S2
X-Coremail-Antispam: 1UD129KBjvJXoW7Zw47GrWxuw15Kry7tF48Xrb_yoW8Ar15pr
	Z5Gry8trnYqFyxXw1kJw4xAw4Yv34Fka45Kr4rWFy8uasxW3y5A34xKw45AF17AF1kAryF
	vw47u3yfKFn8XFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUv0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xS
	Y4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUAVWU
	twCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Gr0_Cr1lIxAIcVC2z280aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5
	pnQ5UUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

On Fri, Jan 01, 2027 at 04:52:49PM +0100, Greg KH wrote:
> >  	usb_get_urb(urb);
> >  	atomic_inc(&urb->use_count);
> > +/* Order use_count increment before reject check; pairs with usb_{kill,poison}_urb(). */
> > +smp_mb__after_atomic();
>
> This feels wrong, are you saying that after every single atomic_inc()
> call you have to make a call to smp_mb__after_atomic()?  If so, then
> why not:
>
> >  	atomic_inc(&urb->dev->urbnum);
>
> Add it right here :)
>
> How did your tool find and test this?

No, ordinary counters like urb->dev->urbnum do not need a barrier.
urb->use_count is special here because it participates in a two-variable
store-load handshake with urb->reject:

- usb_hcd_submit_urb() increments urb->use_count and then checks
  atomic_read(&urb->reject) in usb_hcd_link_urb_to_ep().
- usb_kill_urb() and usb_poison_urb() increment urb->reject, execute
  smp_mb__after_atomic(), and then check atomic_read(&urb->use_count).

Without the matching barrier after atomic_inc(&urb->use_count), both
sides can miss each other's increment on ARM64 and RISC-V. The error
path in usb_hcd_submit_urb() and __usb_hcd_giveback_urb() already have
smp_mb__after_atomic() after atomic_dec(&urb->use_count) for the same
reason.

To answer your second question honestly: this came out of a static
audit looking for relaxed atomic updates that pair with a barrier-guarded
flag on the opposite side, followed by checking the two-thread litmus
interleaving against an AArch64 memory model. I have not reproduced it
on ARM64 or RISC-V USB hardware.

I will send a v2 addressing Alan's comments on the changelog and inline
comment.

Thanks,
Yang Wang

