Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717628;
	b=zqCl3PAZrYzAAWc1ZZ1nyXZCl8F6yhcdd9XWxVCKNOqb3XwIP0+4ZszEduS6bTyTKKg/
	 x48TtvDDpG6v60tP2TXZ6Eq6MMzbXs1zLJpApHBQl6YcGVjZi/0PVlyQBofM8/plgpWSg
	 q8A7rNhExahpGwuv4nfdaT0Wfn39wax267vONQULGz/ysHJfiQDTBiRwlqciAhdNDqL8R
	 nRJkI20FSQ3zw+pKcXkzWklJsGF3/gnGf/EYdcRxnwcbJfNqzBjTIqNo4QuQO65zQBm0v
	 PkLQkhAeSi2b9WrZdS/Usn2eXpEJUj1KovO2SJgy0noOYsczh6daAz3VOaQzZCXyTrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sn2qUoENWQLxXWBBXXxO0tlwWEQT2TF8lCczdQ+x6SY=;
	b=0K6KRo5/f0xG5r9hrG1QdWwri3If67jomDWh/mZ4TgXN9CabTi5BYwIq+WSl0V5O+Bum
	 Enw60NXAe9cGJTkzN0vk4iuVJi0xLlQkXZnzNI6vLAVaz8yCXzGHeg5Dt0t+8FNA+fpyx
	 HrFzeiDDhz+fb3WjG17GfgBTynKezRpD4p1XzpJ6T9jkoE8C8/CaShKRBtttNBeOCY86t
	 L48I+tRSwWWQc8X3z265tmTR9R0UiVWiH8GJB935BUEmjR9c86dMA0CtzhIVpSrn1qyQx
	 x+C5MGtmAXVuxP9IH8dblaDUg/93+zwiZwOp4Ivsol+JeLgDhrxsCswRvLlxOJRY4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw+Hiceh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F5A606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 22:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yw+Hiceh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F8D1F000D9;
	Sat, 19 Dec 2026 22:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717627;
	bh=Sn2qUoENWQLxXWBBXXxO0tlwWEQT2TF8lCczdQ+x6SY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Yw+HicehpI9vRIvFued0X/tsUn+d1s8GZcTSV9DG3X2YXDrVVgemQCPE0H6K/73QJ
	 HK3mq2arIV8iMiW6MkoWgecufhPWbVLteHU+HNNFXoolezbzMFrAvhEPYXSDDoEqxp
	 5A897iltpaoRE7Eu2RyEHYls/mHjh8EprUKyMKS2MqL0sHzSbHVv+pQcjKODNgFH8t
	 jqj8AA21VqICBlr75l8pS2iq2CWdJpCSiAKAo0y4MiZXRTZzjJRH0KOgmKhuGgj0jW
	 h9cNjWGazrEjg27mgfopmOmM8g/kM/mndDoGzSOlcJxC7URSzsph+YS50+HJxtF75a
	 8S8J4TB98w4uw==
Message-ID: <sashiko-outbox-279851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: xhci: sideband: build sg_table per segment and
 check dma_get_sgtable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219215059.23525-1-davemadmaxxx@gmail.com>
References: <20261219213003.21882-1-davemadmaxxx@gmail.com>
 <20261219215059.23525-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 22:00:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] usb: xhci: sideband: xhci_ring_to_sgtable() drops sub-page
  dma_pool offsets
--

commit 6bba268c1a44282f030e850053ae609a80f8bfac
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

usb: xhci: sideband: build sg_table per segment and check dma_get_sgtable()

This commit replaces the pages array and sg_alloc_table_from_pages() in
xhci_ring_to_sgtable() with a per-segment sg_alloc_table() and
sg_set_page() loop, and checks the return value of dma_get_sgtable().

> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sid=
eband.c
> index 6f7712f950331..832623cea315b 100644
> --- a/drivers/usb/host/xhci-sideband.c
> +++ b/drivers/usb/host/xhci-sideband.c
> @@ -18,48 +18,48 @@ static struct sg_table *
>  xhci_ring_to_sgtable(struct xhci_sideband *sb, struct xhci_ring *ring)

[ ... ]

>  	/*
> -	 * Rings can potentially have multiple segments, create an array that
> -	 * carries page references to allocated segments.  Utilize the
> -	 * sg_alloc_table_from_pages() to create the sg table, and to ensure
> -	 * that page links are created.
> +	 * Rings can potentially have multiple segments. Populate one
> +	 * scatterlist entry per segment with its page, offset, and
> +	 * TRB_SEGMENT_SIZE length so non-4K PAGE_SIZE kernels preserve
> +	 * exact segment boundaries.
>  	 */
> -	for (i =3D 0; i < ring->num_segs; i++) {
> -		dma_get_sgtable(dev, sgt, seg->trbs, seg->dma,
> -				TRB_SEGMENT_SIZE);
> -		pages[i] =3D sg_page(sgt->sgl);
> -		sg_free_table(sgt);
> +	for_each_sgtable_sg(sgt, sg, i) {
> +		struct sg_table seg_sgt =3D {};
> +		int ret;
> +
> +		ret =3D dma_get_sgtable(dev, &seg_sgt, seg->trbs, seg->dma,
> +				      TRB_SEGMENT_SIZE);
> +		if (ret || !seg_sgt.sgl) {
> +			if (!ret)
> +				sg_free_table(&seg_sgt);
> +			goto err;
> +		}
> +		sg_set_page(sg, sg_page(seg_sgt.sgl), TRB_SEGMENT_SIZE,
> +			    seg_sgt.sgl->offset);
> +		sg_free_table(&seg_sgt);
>  		seg =3D seg->next;
>  	}

[Severity: Medium]
Does seg_sgt.sgl->offset actually preserve the segment's sub-page offset
on non-4K PAGE_SIZE kernels?

xhci->segment_pool allocates TRB_SEGMENT_SIZE blocks via dma_pool, so on
16K or 64K PAGE_SIZE kernels multiple segments share a page at non-zero
offsets.

However, dma_get_sgtable() assumes page-aligned allocations and all
in-tree backends (dma_direct_get_sgtable(), iommu_dma_get_sgtable(),
dma_common_get_sgtable(), arm_iommu_get_sgtable()) hardcode sg->offset
to 0.

As a result, any segment at a non-zero offset within a dma_pool page is
described as starting at offset 0, aliasing another ring's segment in the
shared pool and disagreeing with sg_dma_address(sgt->sgl).

Passing offset_in_page(seg->trbs) to sg_set_page() would preserve the
actual segment offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219215059.2352=
5-1-davemadmaxxx@gmail.com?part=3D1
