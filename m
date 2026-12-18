Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619063;
	b=G+SR6j2JKQOnWwulPTk0N4iV8DJp6LoqerO9ktwuckz79/Lv+K9IihPVJdnD2hUFWZVY
	 cByhaxWSu9jHpCvttZ5r3ZzaW/iquIYqo6twgiMxdE+CXmNDaKsPf1AHqlhvqFnmcue8A
	 T0kP//ZRTKMCbqWWCj0ZenMW5lNRQYo5/IicHPqPuauSbDxyT2HmzQw+CRVc5E2D5uERv
	 Rf8w3ciANfN+R4jo5Zcoeu/K9KuKyKe3lM6GDJe14wZzeTcE68gT3l9psfDOuwpbtyd5m
	 lH9G9V8t+aV8rLviR/lc2IC9bruiiVFkWLmdekGdVGWQ/RnLemCrhTzQHSGPfznrfwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=85WODb7mtXRCx1AftswVAXzN4X39Df2/CHg1jx4G+no=;
	b=yv+0pdhScmWWm0ZjptEbYUeaWC3JaEp0nL5K85z54udKgIVILx6ioAT3ei0m3CpXyPya
	 JoSH9xbL/V6qaHM1ZIJ8oSOeYQE5LmnQcbfFU8kVMANOYpVavJz/xPDpH4u2SA535+Smw
	 z2NMDxe76OIkRsaS39eQb2v5V3B9jLY5WuQMhMbodyYzN0JvuUjAfQxFXy1qplmrILSJV
	 +bJ++6q0YixJuPbHXzc2jU3naMnBvPj2MNYpc+ZsJME026g7sHCW/c7KCPr8e49VgNJ/K
	 T3jHlEhzJO/M1rxiSl1pRbnQ0dVq2R9kqKP+xLa8OreaxJ9OMWhvTfD9L28t9Raxl5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZi9GMFn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D645606A33B
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DZi9GMFn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB6F51F00AE8;
	Fri, 18 Dec 2026 18:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797619063;
	bh=85WODb7mtXRCx1AftswVAXzN4X39Df2/CHg1jx4G+no=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DZi9GMFnCZhn0kZSVuB9t34nk1U/1LoN9sI8HKtpUipAFJ+eRdylTErnP5gJ/VkdL
	 h9D9J63jq2ryx90FDAE2Rertknu0DRJk5GRjd45CLg4jhGW2e4eoMPdBpoGq5K4YOt
	 9Rt9ekzbWDtjZ+Q6GpJwqyQeP4arU9ZguyVaLph+4QG+6mM4hCzHclcwE6Nr7yjFV+
	 tCko+gK0nr6t5bwdMLNzTjxKvlRcDGPopS4T0RgOdjN1MLwqSdvMol7xSkLWi8vbrD
	 mEUoj4AYyLl0BZpuv3OLqkB72Yfy+LQfwAvVnwYSMgHMzHgdPsZf/s4388SKaFAw2S
	 LBlgkXgiTLTJw==
Message-ID: <sashiko-outbox-278403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] usb: dwc2: gadget: mark completed isoc OUT
 descriptors host busy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vadim Yuzifovich" <vadim@yuzi.co>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218182422.49650-4-vadim@yuzi.co>
References: <20261218182422.49650-1-vadim@yuzi.co>
 <20261218182422.49650-4-vadim@yuzi.co>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 18:37:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc2: missing Fixes tag for commit 729cac693eec
--

commit 7344c3c509269669443c10c3d373cc6a16043fb8
Author: Vadim Yuzifovich <vadim@yuzi.co>

> usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
>
> dwc2_gadget_complete_isoc_request_ddma() walks the ring from
> compl_desc while descriptors read DMA done, and leaves them that way.
> A descriptor is written again only when a request is queued into it, so
> after a lap of the ring the loop can reach a descriptor still marked
> done from the previous lap. Today that happens when the queue has run
> empty, and the loop stops with "ISOC EP queue empty". Once a request
> can be queued while the chain is stopped, as the next patch does for a
> BNA restart, the loop would give that request back with the status of
> an old packet.
>
> Mark an OUT descriptor host busy before its request is given back.
> Isochronous IN is left as it is.
>
> Signed-off-by: Vadim Yuzifovich <vadim@yuzi.co>

[Severity: Low]
This looks like a bug fix for the single-ring isochronous completion loop
in dwc2_gadget_complete_isoc_request_ddma().  Should this include:

  Fixes: 729cac693eec ("usb: dwc2: Change ISOC DDMA flow")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218182422.4965=
0-1-vadim@yuzi.co?part=3D3
