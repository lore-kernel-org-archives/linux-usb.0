Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314135;
	b=K0ojnGsZdp/19+FSBnKZykoLvNZYIJYgu08kZ7lxVPg6Ax8dIyzINGarmysYVUYuNL26
	 Wp84KN/9zuG9QW/lDzTvKyAcgZobtmwyeHEPX/rHsHA4AitYFsq9DHALNYTnevgRCsbYy
	 LLFVQXLSvo7Fb0mi+I3j3FpkekwUh7kWSB5yZ4ASpFk8RzeXAwcU7sRZru3wM0jUmrdyl
	 rijRx5YV45dd/UVQL8o5UO1zYXUSYCkfT4zmrjfo66HtyCt6Rx2wySs4zzX/WgEYFaTYy
	 SkxQAIARJG7HnT2dwWVOajXP4osWMGcHbKu/Sr1rl+dtk6glMrdjx5QW9XgtJdcXxeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=lH7IRw42H1j8mip7nE7h9GtiHdVdyZUA2GOCs6YRkI8=;
	b=0dp3T7Cmifwg6XaAqbp0WB1d48GB99V3t8FMpRXKmIUwr0fglWGAiDWZRIs6vukzND/j
	 9T/1PDmdNy8M0bHZf2l9slxSAUJ/413OIpI9KcAGcgHbji/Egsx2+tt1u6JDw0R60jD/X
	 xwMz3yFNkOHFdZF6g+n5HgPBw63rozEX2f2jCOm79LBTWoV0qImYIpW7iook1kfUYX9vs
	 wdCrhxruPmctVsYM7rovEvSmM/bA0GcvjHo/7CHQb4aRVYm1ELeSMi9o2M1+jRyEq7NVb
	 orjuhCjat9gWq79MEN82p8ofGkYgjs0sSC2IyOWPEisjofGhr8l1PFq939hjuDZ+7Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAvb8Rta;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFF76606A322
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 16:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAvb8Rta
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE741F000C1;
	Thu,  3 Dec 2026 16:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314135;
	bh=lH7IRw42H1j8mip7nE7h9GtiHdVdyZUA2GOCs6YRkI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kAvb8RtaWgpZqWmUQGL5XYJXvJtthaX5Sq3aq+3cWHzuZHeELm/ZmcEQcNHdmR2jf
	 uEVE0jti/KzG3lu00+/n2kvYJdzgDVrIpnZlL8Pxhu0uLV5nGEHWtXId/DyjGC+Mei
	 B9QyEMG90FeBn6VSLYr0MB0FOAPodFjh7VnGkegcSjObvxpHhi6VjMDEHPirEGuOU9
	 U6DHlIovGIl46l703L7UipTKKBC/TvVeBf+QUB53D0ifkWzhBY/djfS6XDp11mdzI1
	 NHEvW6JJVQYG6p4sgaMtUFXp2sPCO+fqVRvUtXWbNdQF+fgar+oehJ78agDNywmOJm
	 C9v+cyxT1TnmA==
Message-ID: <sashiko-outbox-248177@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdns3: gadget: fix missing ZLP for ep0 data
 transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongchao Wu" <yongchao.wu@autochips.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203154939.1039614-1-yongchao.wu@autochips.com>
References: <20261203154939.1039614-1-yongchao.wu@autochips.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 16:08:53 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

> When an ep0 data stage IN response is an exact multiple of maxpacket
> and shorter than wLength, the queued zero-length TRB is never processed
> because the data TRB lacks TRB_CHAIN, causing continuous IN-NAK until
> the host times out. Set TRB_CHAIN on the data TRB to chain it with the
> following ZLP TRB.
>=20
> Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yongchao Wu <yongchao.wu@autochips.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203154939.1039=
614-1-yongchao.wu@autochips.com?part=3D1
