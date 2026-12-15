Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342603;
	b=YgCJ20dhlujfCs9nkOPmgG2e1WnN4Rxyz/4KtZkdfxRlbtjthukTcc2+coodybF3tvz0
	 zXIF+2MbuymhcrnK/3HT28LWNH8tyLifdfeD5iY1w9zeE3nirq+r4uf5iT5MOzAj6glff
	 yChw2LOfszGj+gbXG+Ci3T9KaWhLxnatwhFkpljuOg0/pImZSr7Ud7VALFMSswu4eiQMp
	 kdG8DHgpqd6D/lDgzrQLlSrI4jLhmbSrHzaJL+/hi5Al2feL2sx9TnTEwRqyxLE/3OKV2
	 xb5GzVLDsDVs5KWa4HJNrTAafavmHyXdbzXaXTlOqiR0U+V/VHnqM+Upw8swC8XinKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342603;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Rt4AwTD543jqlvipbuL1IgtIa+xsdK0xN67fO7v0AT4=;
	b=lqbq5ga7w6g5eQV9OBDNTg6vmHT7IoEfBF/QHXG1wQbrxFKcwr734jVla8cTQ5RHyS/C
	 wlGQ848GuVcF24UhzXLbhJbHp+ZoiCMBPEUsF/nL2M0Q5ZeYw+m0wR/7uc3i4ktqN7YC5
	 1Cqhdipi691FpwdYaR4ILSlgHgT33r885/3vBME0y5XW30D1AVM/mbeZBfbhml5tol6GJ
	 l2A6xF6MHemxfG4bSRz8WDQpEKu7C0E4OvHgiH820WBkneSJyr/pnzDxxzLpfT/6pja+Y
	 7sw/sL9cTY7azvjvKeUBv8IA+7GJfdEkVw3KoeI/sjLHwnFAVj6FTCW6SR9wALLyobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGK++3tt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB58606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 13:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGK++3tt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9AEB1F00936;
	Tue, 15 Dec 2026 13:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342603;
	bh=Rt4AwTD543jqlvipbuL1IgtIa+xsdK0xN67fO7v0AT4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RGK++3ttnExNM5yvV37epIYCJ1zklVdDpluyOPLRfIFZ/nCk6KbPcvu6/LM75Xh9C
	 dRgAE1jDU4V95XqZKCZa80H3axcDAgrHzzUD4PZe2xHmkxy+9Vio0aVnIrTVshBWkd
	 H6GkE4DaD3kvsUkJMEm5KUaC7QcYo4QScNsBt7WRd3M9/wuf8XyPoThLlTYkoUT6sj
	 CcxTMlmTl5FU05eZ36t5guBVPuVBxHB+7ggHdxIhvIENUJZBmlPiRscEUVILYSJm/t
	 J21IyxmVz0gS1Ee4HrV9wvk8cuDe2zZ2UV+Qfih4WdY4kDKY8AcKPplNqFT4wG/hUr
	 M6OP1uja00Wbw==
Date: Tue, 15 Dec 2026 15:49:58 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Basavaraj Natikar <bnatikar@amd.com>
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Basavaraj Natikar <Basavaraj.Natikar@amd.com>,
	andreas.noever@gmail.com, YehezkelShB@gmail.com, Sanath.S@amd.com,
	mario.limonciello@amd.com, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 4/5] thunderbolt: Retry DP tunnel creation that was
 skipped while frozen
Message-ID: <20261215134958.GD537374@thinkpad>
References: <20261215103728.2585571-1-Basavaraj.Natikar@amd.com>
 <20261215103728.2585571-5-Basavaraj.Natikar@amd.com>
 <20261215105916.GD210128@black.igk.intel.com>
 <e13550ef-28e5-447e-b07c-e5d3042482e4@amd.com>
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
In-Reply-To: <e13550ef-28e5-447e-b07c-e5d3042482e4@amd.com>

Hi,

On Tue, Dec 15, 2026 at 06:29:44PM +0530, Basavaraj Natikar wrote:
> 
> 
> On 12/15/2026 4:29 PM, Mika Westerberg wrote:
> > Hi,
> > 
> > On Tue, Dec 15, 2026 at 04:07:27PM +0530, Basavaraj Natikar wrote:
> >> tb_dp_resource_unavailable() queues tunnel_dp_work to pair the remaining
> >> DP IN and DP OUT adapters once the tunnel has released its HopIDs. If
> >> the domain is frozen before the work runs, tb_tunnel_dp_work() finds
> >> hotplug_active cleared and does nothing, and nobody queues the work
> >> again when the domain is thawed. The adapters are then left unpaired
> >> until the next plug event.
> > 
> > Hm, when we put the DPRX work to hold during freeze it will keep re-queuing
> > the work as long as the control channel is stopped, no?
> 
> Yes - for the tunnels whose DPRX work is held, the completion and the
> tunnel_dp_work it queues happen after thaw, so those are fine.
> 
> Two narrow cases remain:
> 1. Thunderbolt 1, where the DPRX work is not held (tb_dp_dprx_poll()
>    returns early), so tb_dp_tunnel_active() can still run while frozen.

TB1 should be fine, the tunnel is already established and there is no
polling going on that needs the control channel.

> 2. tunnel_dp_work queued just before the freeze, e.g. after an unplug.
>    tb_freeze_noirq() only clears hotplug_active and does not cancel it,
>    and tb->wq is not WQ_FREEZABLE, so the work still runs in the frozen
>    window, sees hotplug_active cleared and does nothing.

And this one, I'm not really sure it's worth the added lines and the
variable. Users never hit this. I would just drop it for now.

> In both cases the DP IN adapters stay unpaired until the next plug event.
> It only matters if the system keeps running after thaw, e.g. when
> hibernation fails after the snapshot - which is what this patch handles by
> re-queuing from tb_complete().
> 
> Thanks,
> --
> Basavaraj
> 
