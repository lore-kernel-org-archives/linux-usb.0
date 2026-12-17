Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515739;
	b=PfPPEIdvV1Giqq1F+wo5lNAATTvIZyy1KKP/ARIu4vEj55BlAzpctWy5omnhvV/nsVEr
	 v9PAJn8mmbsb4Wv0vQPXgH9LM1GlR2c8fZlryQXaqkHW1p7YvMyJr6W4Oelpeo44usmXd
	 93R5fFAGS/XzlkaEt8amM25rWRbe7AhkJloqnxwCgf79QCOCrwtYm1kDwJB3OGREjCzJM
	 3LiswDexOWxwb1PN+Mo86mZunkngoVfDpxfkV6bxdMgTbqXlKrxqQ356d+rSv0Dte8LLg
	 I0kAmJsVbbrWnhobpt7m8kQCkrbDYYGhShaExMz1E2KVH0bTo3P/w6wKyOOEOscSN8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515739;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=O4ykE9ieJ4i8VxFTYlBbW1JMtkLLQ2H8c6HMJ5V3yL8=;
	b=HpZf7I+P9zg0ppLfvTZ6M7awqh8fllIZAKvTt+SGXgZFlLyccqs+1VD6P2o2/75Wbjwc
	 LUr5RkuOpJEtSqFCFQWetUDKaX1lkedat8iNYksP46NDdLaaSP4lknjSWKLlqqmSAviJ/
	 8X4OqpW7wVUFR8EHhh7CTmQFn0pd6a0+7KxdLlh1MXpqUWWy1V/vU9MNBaVCJ/wggmT48
	 UioxaPjDhMWTG4QgGdGMzli0wXLnhUIn6Bs0n/rVuqHSLtanuKrquZihfQ/cc+KQktGeF
	 ZWlCjjgMicG7PFr7MSiMa89NIntAXoE/pZt7v+o+0YZKaDil1XlW2u/vNPP7/bFxFEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3SWSfw5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A99C606A32F
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 13:55:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3SWSfw5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6F8B1F00936;
	Thu, 17 Dec 2026 13:55:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515739;
	bh=O4ykE9ieJ4i8VxFTYlBbW1JMtkLLQ2H8c6HMJ5V3yL8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3SWSfw5RLkb6UoR390mRtCcdVGXF5DFROfYijXmCkA3AXEHWFtDULTzeBrt9o+U7
	 DDMP9hWkXWA8nOrPeAoigTRgKtw4nzEuj7FcYHfmrJ4qVQXKkZGx9oIQmQm2BbZ32f
	 Yd53wUHNSDKuAo5xrrxau5HNwiqEEZj1Vom1XarPSi0eh0lv40JSUHaOZIqAt39arC
	 CDyodymbXT+oZx7QwD93eVn5sgz4kQVQk3Xzm2xTly7tobtlkE7doLe2m7tIqRo28k
	 UbuUgB3ARQjJ5az7DJyIHwSYjCmoSc/787gnfh8Grok/U1tst+k0ICEZa99qbhTnby
	 mxYpNyyC7j90w==
Date: Thu, 17 Dec 2026 15:55:35 +0200
From: Mika Westerberg <westeri@kernel.org>
To: =?utf-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	andreas.noever@gmail.com, YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org
Subject: Re: thunderbolt: host-to-host link does not come back after replug
 on JHL9580; delaying the retimer scan avoids it
Message-ID: <20261217135535.GA2780@qnap.lan>
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
 <20261215110406.GE210128@black.igk.intel.com>
 <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
 <20261216072201.GJ210128@black.igk.intel.com>
 <CAKj1K6HQ-fcEh6v+7hfvfpKSE1-zqkONFkvsRTa0pN-pKXJabw@mail.gmail.com>
 <20261216121328.GL210128@black.igk.intel.com>
 <CAKj1K6H2qXX=W7D6Spv-ScE_hrwV_TBjTueJS9GLm1qLm3sy_w@mail.gmail.com>
 <CAKj1K6Hd5ubrM6K_ehTBMYYoU+x0Bd5+A7=YQSZFr_p7rL2Fpg@mail.gmail.com>
 <20261217112803.GN210128@black.igk.intel.com>
 <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAKj1K6Fsn--4qyT6R_1P9_bdPwcF=ER-roq-S6KAL02EKOW8sg@mail.gmail.com>

Hi,

On Thu, Dec 17, 2026 at 10:44:08PM +0900, 全開スロットル wrote:
> Hi Mika,
> 
> > If you simply comment out tb_retimer_scan() and drop the delay, I would
> > expect the same link drop happens?
> 
> Yes, the same drop happens, but the link comes back.
> 
> We tried it with no delay and tb_retimer_scan() not called in the XDomain
> path (module parameter in our test patch), on both machines, booted with
> nothing connected. unit1, first plug:
> 
>   22:26:17.736481 hot plug event on 0:1
>   22:26:17.737401 host scan: delay 0 ms, skip retimer 1
>   22:26:17.849549 hot unplug event on 0:1
>   22:26:18.014509 hot plug event on 0:1
>   22:26:19.282140 0-1: new host found

Okay I see scanning the retimers over sideband messes the second plug to
be detected or something like that.

> The first plug and 6 replugs all ended with "new host found", no failures.
> In all 7 plugs the link dropped once, 40-128 ms after the hot plug, and
> came back 164-169 ms later. (In the 1000 ms delay run the first drop was
> at about 560 ms; we do not know why it differs.)
> 
> So the drop itself does not depend on the retimer scan. What differs is
> that with the stock driver, where the drop comes while the retimers are
> being read, the link never comes back. (In the stock "first plug after
> boot" log we sent earlier, the unplug was about 117 ms after the plug.)
> 
> For what it is worth, we have never seen a retimer device show up in sysfs
> for these rear ports.

There probably is not but in general there can be and and you may want
to do something about them too like running lane margining or upgrade
their firmware or so.

What we can do still in your case is to check the traces if there is
something we are missing. You can take tbtrace from [1].

Then do:

# tbrace enable

then plug in the other host and repro then,

# tbtrace disable
# tbtrace dump -vv > trace.out

and share that with me along with the full dmesg (there is
scripts/merge-logs.py there too that can be used to merge the trace with
dmesg so we can see both at the same time).

[1] https://github.com/intel/tbtools
