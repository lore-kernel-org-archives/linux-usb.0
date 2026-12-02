Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796237371;
	b=gn18dOy6T/gU44Va5/BilA8eKLXJA3NL+qRFRCVwFWi/0v+ZBW1CgmFsv6uEAacuwfbf
	 BVcZCVoQGWyuRXWrXzOXh9SZT2Mpr8GnJ1hwNvmu+kjaCGJ3eSUSa71dGVnqhcqv0yvJD
	 xLSCV2LVem/MCabv8Mre8xtcaNhIGSlp2JPfTHHXp4lyBIeRwrog6b5FNk9jfqlxbPQU2
	 c0kzbmd81wxZwAEYEhEm29b3puDUEClSVT9euRD0UYrbyKxgo0n1BqPiP8fi9hHdyz3dc
	 N+1nni/7AqqBvJ4DMl5J6b2LEpLabYvDnbDrNgYtNMlMRJfxasWskNSgeERIR73gcsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796237371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
	b=eKFXs1KLtVc2escy3exkfvUsZPvIP9iBjymdE6KUnTbRoRRZ31P9myWnTsIIeOXlJlky
	 zBM4Y2y3lnAhZ0eRyuNkrVhlXgDm55SFljKBtFmuoIibQtGuAF7nf/2lqhstXCNDOn+km
	 lo5N+ujU61LBI5KgPKB6kHsUzzUWNk4wJZhOjzkV1xgpa15Cm/0o8pODZUIYFIZcLeOE5
	 7ioZ8dibbdYmOKnf4ScFW0CLU29prThthW9rzkKknydyJhQSHNqD56Nj6oMOcWWaGepsh
	 kwSTb8pMliw/339SFYnGackVEHeYIQqtqWKqKsUs9ux35pCZJq+BLFEacptWGI/16Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JxXIGl2w;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E26606A32D
	for <linux-usb@vger.kernel.org>; Wed,  2 Dec 2026 18:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E26606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=JxXIGl2w
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5365d725440so115803641cf.0
        for <linux-usb@vger.kernel.org>; Wed, 02 Dec 2026 10:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796237369; x=1796842169; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=JxXIGl2wZkDDRG2Qbsn991MwlEy2tvnBWpd3/q95E5JwPXGYJWS3Nou3iESPkto8JM
         8jg6yMDO2PXUODqEN2se147bv/np+/ibqPSmOBWOJmjiXrBmRR5YgK8puMeF+AmnYhVc
         r9y1LE14qQjmJJTPjS1mYkHzQCSLr0YahFOgHqwmoOh5tx9h7Ke7jYUlCOaZTwOXsAR2
         c9JUocJhvVEqFHV6stnF/SPU4J8Ugb4ggRoN1ojMn8sctySSg5lO2AGB218a3KhaN2R1
         ewwe/3Ox6tKpCDl05v84U3gHsoNHM5ovYKY1iP4qO6O15CXRwn9o0HTC7zRHN6QOGObk
         /u7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796237369; x=1796842169;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SVLSEXnlMw6fv0quU09HIGNeeQ3wLLMag4TurfFjB6I=;
        b=n2CYAt5+rPT5OHT61aKoY0T0YGCtec8cRrlXJSTV7+oMJ1ArTcNripJJ7jQi02jlO7
         8PWxARlRaxEUjx9LmOircmQP/NgI7RYJdvc4vypDjWwZ55L3GlHfd5WdCNOiQjaFezz9
         fVz5dvfSTVaTxfzW5PNFBf6pB0mJqQlLcXgWwzKsVEA4kBH5mmrVJc4nD+ZmozRRvIQ8
         7CVunYB14JVau/HoWF+VmB0pZkK5D/9SzPwKrj8agaUli6u91Ar/8lcbDoGx7Biow0Su
         MSXBPdl/z+B99yLBhiOceDSxtbr0K4+vS5hFl+2xQySAzmXCTTvHP9NruK5fDGY4flbH
         OQ/w==
X-Forwarded-Encrypted: i=1; AL+hErHLo2ftj5Tf8r/Sd2EgCH/RovAysaxaO8PTujJYPM5yBe4zWtZ8tTb5CnZLfANwd6iQSc8X8/G6sQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/alL+UENXFB9N1IhwbhR4eQ/1ISrwfSrmy+1J949Hjw2XfR3K0
	lUv+sMhLcArqIFmo1KaE8GX0IrIYqLNCRTi1e+2SuQ9femA8WzGV13s3F0KeVV8l2w==
X-Gm-Gg: AZFdTZcNxcD2ua6mESr8MwmJ8/w5ZpZ7XCrnt52im4cTgeVLQwgQ1k0HR3QgqFbF4w4
	mvPJoEVOd/V2S0Ew62njWZhIKkIey8p+4m9cI9Ma6+JJAURWZ0TNKQl5DpH7QxXLmCEoogQuL1M
	YwRQAaWC/Fk8E/XQDPm9fznDi7QCucFHmfJfGxOV6fSYlA22PnMOFj67K1PP9GQ2VXPGbmgoWan
	FY78+gmnxRzgNTZO2lXJZs3QaFsyFt2RsYKrQcQzCesy0Ds8WnKiu8gyGtRHlpSXJ9tOSXeMaE2
	+aFdQRU3t6zv+8x9VIzQq6hzw5OGYdZuOvm3kDCmZSeio28n4hkkuuY4u36mrq8DaAdzOHeVypX
	tl/l4qytH9IR+LlRz5vPr3rQ+yjRJTI/RHb0C/Cfl+oa2/17FaJN9vim28s3zI0CqY4h0gU4c+A
	d5At3Pxj6AAdSa1Hh+X3NTt7Ka7gq1NDiIgq4E7SBTrhbr2mTG3ZMi+NPtBg2QSHMNH6qqYcgJE
	7eqqrwkgm4LeZi2Oh6n24sK1+noBaFT38jgWXdx0juEfa9sQkdTbV+VfbfUxDVEiAcP8g1TnNB4
	95oZtff3WaY+Z5pI+P3AbBTZzfoUPk3u9va3XzHCvmmckqPvzZupEZ8I93RH7BF8JibwX2g=
X-Received: by 2002:a05:622a:90c:b0:55c:ec48:199d with SMTP id d75a77b69052e-55d76a904a4mr727550501cf.48.1796237369279;
        Wed, 02 Dec 2026 10:49:29 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d78812968sm343829071cf.9.2026.12.02.10.49.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:49:28 -0800 (PST)
Date: Wed, 2 Dec 2026 13:49:26 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: Re: [PATCH RESEND] usb: mtu3: keep interrupts disabled in gadget
 completion callbacks
Message-ID: <4d821b60-cc59-4a17-89fd-d9329c2b9384@rowland.harvard.edu>
References: <20261130-usb-mtu3-callbacks-irqs-off-v1-1-b3180defb60c@gmail.com>
 <449e050f-4dab-4403-b507-f20514863b26@rowland.harvard.edu>
 <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <8c827a28-e424-4a32-8c16-e8389c5c69ce@gmail.com>

On Tue, Dec 01, 2026 at 10:44:31PM -0600, Ryan Brue wrote:
> Hi Alan, thanks for the look.
> 
> On 11/30/26 12:18 PM, Alan Stern wrote:
> > This seems like a strange approach.
> > 
> > Yes, interrupts certainly should be disabled when the request's
> > completion routine is called.  But why explicitly disable bottom halves?
> > And besides, doesn't spin_lock_irqsave() disable bottom halves already?
> 
> Not in the sense that matters here. spin_lock_irqsave() turns interrupts
> off, but it leaves softirq_count() at zero, and mtu3_irq() is a threaded
> handler (no primary handler) since 13118959cb1a. So the completion runs in
> task context with interrupts off and neither hardirq_count() nor
> softirq_count() set. netif_rx() checks exactly those two counts, and when
> both are zero it does its own local_bh_disable()/local_bh_enable().
> local_bh_enable() with interrupts disabled is the WARN that 625dd9076e35
> intended to fix:
> 
>   WARNING: kernel/softirq.c:430 at __local_bh_enable_ip+0x17c/0x188
>     netif_rx
>     rx_complete [u_ether]
>     usb_gadget_giveback_request
>     mtu3_req_complete
>     ...
>     mtu3_irq
>     irq_thread_fn

I'm confused.  At the start of __local_bh_enable_ip() in 7.4-rc3 I see:

	WARN_ON_ONCE(in_hardirq());

and preempt.h defines in_hardirq() as:

#define in_hardirq()		(hardirq_count())

So the warning shouldn't fire, since hardirq_count() is zero.  Am I 
looking at the wrong warning?

(Logically the behavior you describe is inconsistent.  There's nothing 
wrong with disabling interrupts while in process context, and there's 
nothing wrong with disabling BHs while in process context with 
interrupts disabled, but then enabling BHs again provokes a warning?  
Even though it's merely restoring the state we entered earlier with no 
indication of a problem?)

Anyway, I see in the kerneldoc for netif_rx() that callers in process 
context must not disable interrupts.  Since u_ether's rx_complete() will 
run with interrupts disabled, we need to leave process context somewhere 
before netif_rx() is called.

> Disabling bottom halves explicitly, outside the irqsave, means netif_rx()
> sees softirq_count() set and leaves BH alone. The NET_RX softirq it raises
> then runs at our local_bh_enable(), after interrupts are back on.

> > Also, why should a networking gadget depend on some particular BH
> > setting when the completion routine runs?  Different UDC drivers will
> > behave in different ways, and the gadget driver has to work with all of
> > them.  The only real guarantee is the one stated in the API, namely,
> > that interrupts will be disabled.  If the gadget wants more, it has to
> > take the additional actions itself.  The UDC driver isn't responsible.
> > 
> > Alan Stern
> 
> I agree that the API only promises interrupts disabled, but I don't think
> u_ether can take those actions itself. Called with interrupts off from task
> context, it can't call netif_rx(), and it can't wrap the call in its own
> local_bh_disable()/local_bh_enable() either, because that hits the same
> assertion. It would have to defer the receive path to a work item or
> similar.

This seems like a huge oversight.  Or is it perhaps an unstated 
assumption in the kernel: Disabling interrupts implies that BHs are also 
disabled?  If that's so then mtu3_irq() shouldn't have to do anything 
special -- when it disables interrupts, BHs should be disabled right 
along with them.  Another symptom of an inconsistency?

Would holding an otherwise unused spinlock around the netif_rx() call in 
rx_complete() avoid the __local_bh_enable_ip() warning?

> The callbacks used to run in hardirq context, where all of this is fine.
> They stopped doing so when mtu3 moved to a threaded handler. For
> force-threaded handlers the IRQ core already brackets the handler with
> local_bh_disable()/local_bh_enable() (irq_forced_thread_fn()) for this
> reason. mtu3 threads its handler voluntarily, so it doesn't get that. dwc3
> had the same problem and fixed it the same way in the controller, in
> 84918a89d6ef ("usb: dwc3: gadget: Let the interrupt handler disable bottom
> halves."), which this follows.
> 
> Also, the BH part is already in mainline: 625dd9076e35 (in v7.4-rc5)
> switched mtu3_irq() to spin_lock_bh(). That made the callbacks run with
> interrupts enabled, which breaks the guarantee you quote: u_serial's console
> callback takes a lock that printk takes with spin_lock_irqsave() on the same
> CPU. This patch only restores interrupts-off and keeps the BH disabling.
> 
> If you'd rather see the gadget side changed instead, I can look at that, but
> mtu3 would still need this fix, since 625dd9076e35 breaks the
> interrupts-disabled guarantee on its own (my bad :|).

Yes, I agree some fix is needed.  It seems very odd that _all_ gadget 
completion handlers should be forced to run with BHs disabled merely 
because one particular gadget has this requirement.  There ought to be a 
way to do what we want without affecting other gadgets.  (The same goes 
for dwc3.)

Alan Stern
