Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393330;
	b=nSIAHwYUuda1NRlZ2vHRB0Txj+XcHwwVCB0MCB3iaUqUjoeenOxJtd7uOZrdeMxBdD4A
	 NZFlbv2GD0AWVeZX7pp7RHv7fsiQsWUvPbqAkiFZok2jewp0E2vgB6agqOr2nd/jmQpze
	 QhQa3zK7TDn1e1TJjK/QbxIaYB+l5PH+nN2Y16hqBAhADtm1z3oG3i1tjzxr0Tw+YdDxY
	 NbLCTwPxzWSFKwXXzHjtO2zeeTIQwdEg2bmfgXicnUzVNFU7iqajo033h2u/ON/LhBt/1
	 LknCuGBLP7p9H6tXQrhqQ/PXBOy2zMyhAUxU/LoDylfkni07jFrsOtLM1yVe7qB11+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393330;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
	b=AwNOZwBqbxY4E9CLRmIQuOKigGDPklyWOJJmxKaJVbAUDS/O3Xj2pfWrqqZxFC0i6qfQ
	 HSYgTOkE42xn7mCjmHlnOQxQjopUKGOwOqAKGEnl0wMlJUG79kEF8sZLrRlk5c7A6eaSe
	 1PykPbSqshKnXKjFDMD0LhmKL0i+MrJ+BbS/VtRJLvhUEiUL3vzshU6wak9JArwE2tTF5
	 soU4z75lhtdb/BNT9n1aCkG6mBkbUcvF6+3g1+s4fdz1cTRfXiv1vs3ZaFtDHUd+qQ4D5
	 vVFQRRK0qMB05yKRtE0hQxZzV5N0s+XYFj/aVC3gsZQCYKwze1srPdhzy53BBpTTOhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbVmk9zQ;
	arc=none smtp.remote-ip=74.125.231.136
Received: from mail-oo2-f8.google.com (mail-oo2-f8.google.com [74.125.231.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ED5606A329
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 03:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ED5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YbVmk9zQ
Received: by mail-oo2-f8.google.com with SMTP id 46e09a7af769-860f8b7b943so609080a34.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 19:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393329; x=1797998129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=YbVmk9zQu9NfmiPT0smQ3GN7hxpsjKeKBNqTCWKtPiv4BxBUYTP5Kh0ef+6gIzU/VS
         svMHhIGPWNtdOKKEItnuPrYuJJ6RxmTUGRPhOqWZC8QDTn8M1LwkScNcHApMLUx8yyRK
         Fm8G5HjLkaKOFD98X3JKlvzygLfnqxzRdYryNDSsmoOcj3vpuc5aURl5AMrEn3impDiF
         lPcoJfB27RqLXP1km+J93rqVdmF7TPcEuvG0GvMxHnUfaXl5jOVeF3Lr3RZGoqQYtO/E
         oFeZGNROhhORG1RPBaGwn8yRFscY79DJ0KfDdBOkvj3+XXW0Brgtjgtzf7iWl8hzzPeI
         mnIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393329; x=1797998129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tfBKjp8ZAAwecsxsDGNm6so8Z6MjBz5nVWCHRb/dXTM=;
        b=Gfd+yUAASdHqC7vzlukJ3O3ktVFAZf3V12MyLDXuun1sF0yc+gDGfx6TlxlUpI3CZd
         l38zNiYRxvVmSuVnLum5CepQgnzPoUgbrltkY5E22n3ZPMrQRlBH1yem/sLDDM5dhIfj
         gryFx/5egroOMI5IlVVNnU1Hmaawra0grNe1KOmzoy/9n0pAoQSQc1LIMVHwhs1IkuS5
         AXjKHVo1Stsu5fhZ57I0TO9oiCcap9iTW5woKsLltjFOJtfcbEY28gzNywPBjhJis9/x
         b7zcKvILMgCAzii15keqdjULBVMOh7uIRI/qXTINtiKbOM7wekuGH+TE5AIbqPmw9GjE
         b1vA==
X-Forwarded-Encrypted: i=1; AL+hErF88qPikbCYQyYkG2ZwYy2wLtxTaTqKta8LZlm625JaQC54akg8wsbsHmJfpJinBFvLURyPKpz3rlI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqrkAaW6rPEezb3tmGQCEiKPs+QuY5s6LftqWUWJMKhdE0cEZu
	RshDZqt2HtYG98pDgylRxB9ixWNpwNOopJUfIzD145c7cNJcbxZlbWiBnYzYTVFUhFI=
X-Gm-Gg: AZFdTZey2HjU9fmL4KZd1d9Fa2BbLXYnVHIAY8rxLjzewDHXuObBZ1noc6Mp+9mBhju
	mn2vFMqjksRJlrFWr/69gq2BYWqWbkgkT5chkcKVwXXDi7msxC8OFvUmjFPyOWq7qqz7Y9WyDuX
	VXOk199Z2+dUMMC4jc3YbpZtP1RaXy1OcB2SMdIypNiFXczc523+y6XBwl81FRpPxEXSztPq3gK
	MAvqM4Wm5i6cVt9qkpiSGOsCNocmIlUPbzkG7xkeCElT6NTZ9F8JTv8aV3aKS4c638316KYp97b
	0QD4a8qmfGKp9WNWmCNOo5qlDnjs2x1ZTFxjgJFvBB1VFbSK7DfndRVJLIt03NpwteiNCoh0zL8
	KTdHqIvzD/SgU05PUZvZbTC5aQC43x+DvRchWnm9R1bF8QsAx5G656RpUxkAOqHY/Nn4hjNiCSC
	cn/GlVjvBIs0ywIxQWnifFZDWPxLe4COJvUvgaVjcD0B+vSSnnOqfgF17EMgP2PyHqkzo8WMhay
	3E1Z1Xy7BheJf/xtQX9gUMeIzy+FPdWNmDZ9rNFy89Uvn4ZIkZL9S0z0VxJNYAPurdwubP8wLUS
	F/86PjB0XclPIIWJOTFv6a4nR93EW7musxCZo1XL+fWg2YOXR8aASIDTDc5lMtLqF/g=
X-Received: by 2002:a05:6820:2010:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71f6e3fc777mr1153396eaf.86.1797393328998;
        Tue, 15 Dec 2026 19:55:28 -0800 (PST)
Received: from ?IPV6:2600:8804:5716:d800::d500? ([2600:8804:5716:d800::d500])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-7214e2407d5sm94118eaf.13.2026.12.15.19.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 19:55:27 -0800 (PST)
Message-ID: <1be03ce9-7e11-4293-a5e7-88bef43812b7@gmail.com>
Date: Tue, 15 Dec 2026 21:55:25 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
To: Alan Stern <stern@rowland.harvard.edu>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux-usb@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@kernel.org
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
 <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Alan, I got busy the last few weeks, so sorry for the late response.

On 12/2/26 12:49 PM, Alan Stern wrote:
> On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
>>    WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>>      netif_rx
>>      rx_complete [u_ether]
>>      usb_gadget_giveback_request
>>      mtu3_req_complete
>>      ...
>>      mtu3_irq
>>      irq_thread_fn
> I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:
>
> 	WARN_ON_ONCE(in_hardirq());
>
> and preempt.h defines in_hardirq() as:
>
> #define in_hardirq()		(hardirq_count())
>
> So the warning shouldn't fire, since hardirq_count() is zero.  Am I
> looking at the wrong warning?

Yeah, wrong line, it's the one after it. On v7.4-rc7, it's 
kernel/softirq.c:453:

     lockdep_assert_irqs_enabled();

Sorry for the confusion. It only fires when lockdep is enabled.

> (Logically the behavior you describe is inconsistent.  There's nothing
> wrong with disabling interrupts while in process context, and there's
> nothing wrong with disabling BHs while in process context with
> interrupts disabled, but then enabling BHs again provokes a warning?
> Even though it's merely restoring the state we entered earlier with no
> indication of a problem?)

local_bh_enable() doesn't only restore the count. If a softirq was 
raised in the meantime it runs it right there, and netif_rx() in this 
case has just raised NET_RX. Softirq processing runs with interrupts 
enabled, with handle_softirqs() turning them on, so doing that inside 
the caller's spin_lock_irqsave() section would re-enable interrupts 
under it quietly. The assertion is there to catch that.

Disabling BH with interrupts off is fine, the problem is only at the enable.

> Would holding an otherwise unused spinlock around the netif_rx() call in
> rx_complete() avoid the __local_bh_enable_ip() warning?

I don't think so. spin_lock() only disables preemption. netif_rx() would 
still see softirq_count() == 0 and do its own BH disable/enable.

spin_lock_bh() would set the count, but spin_unlock_bh() would then hit 
the same local_bh_enable() with interrupts off.

> Yes, I agree some fix is needed.  It seems very odd that _all_ gadget
> completion handlers should be forced to run with BHs disabled merely
> because one particular gadget has this requirement.  There ought to be a
> way to do what we want without affecting other gadgets.  (The same goes
> for dwc3.)
>
> Alan Stern

Running iwth BHs disabled is what gadgets got before. mtu3 called its 
completions in hardirq context until 13118959cb1a, and a UDC with a 
primary handler still does, so no softirq can run until the handler 
returns. The threaded handler is what changed that, and the BH 
bracketing would only put it back, the same way the IRQ core does for 
force-threaded handlers and dwc3 does for its thread.

Making u_ether independent of this would mean netif_rx() out of the 
completion (work item, or NAPI), which would affect every UDC. I could 
look at that separately, but I think mtu3 should keep its completions 
where they were in the meantime.

Best regards,
Ryan Brue
