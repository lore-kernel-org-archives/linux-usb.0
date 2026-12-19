Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797719205;
	b=b7Ade8dyo/grS70dOJMTdpK5VYPRLXVU0IXu2PyzhfMXO7u4qlExfNSp1LrQk961G8pj
	 VlXI2KPjTyfMWxEBcMrbALwqD/qrVAO+U0sjd1cRSsHGDseyfwLsvMuQ9h/9bvRlcuRN8
	 984eQXJL//clWLkr2oB17g9z0VJffilhR2KFe2g3A4cRm5K/rQMWxhOO9rs3X0jMtfw4q
	 ohAj6XlmH/waendy6MiQeO7Zq8KOzr1G+ps9k9BauqS/KcqtDbaVUwgmQdDaf36iH0K7w
	 ruKE4N79dmvNFT6qazQE64b0WN2noY44W+xkZ3pk8TLhuly+Egko2geQjn5JoZ2Pr2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719205;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=umluCuuz02l18HBYx4HGV/mvoilieVK9Wi+leeVSoeI=;
	b=J8+j1PmFV4gWubUc0LhOU452foQ9HTRiWd1DJSWTJog3qrQqa87zRZgAitlXQtc/nz+L
	 TWUrDu+doAdW8kF3KeIeXpR/VCGP9jLk/gWJDpyFLEQpkcnMZNI05p7vdnzD0AR5/0va7
	 aiYeHAnpQB7GVEhStZ2Dq6sEnOWj1nOYsGgkZfHbckoOJzOdgfsswTMJBBB6TZwcc9thk
	 yguNQZesRFAJ/GX8TAcBrLOvqPLo3uK87eQwPdy8Zx/HnIjEoJu6DeoUeK2ygraN1Rfhw
	 RQSs2e492vYSt0lBeca3Dw4F27W5DZpljyBk1uwLmTDGuZ6Lg7SMh7Fu3QSYdatb4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeUqRaVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A65606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 22:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SeUqRaVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB62D1F000D9;
	Sat, 19 Dec 2026 22:26:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797719204;
	bh=umluCuuz02l18HBYx4HGV/mvoilieVK9Wi+leeVSoeI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SeUqRaVr/5rdO5cXggX8qTvT4sXc0XZM6lJfn2xtHhXDLialrCkpUqA9W91kWtS/u
	 3RVeGZyP9UVvcctyQz5hY7TOy7uQ/Jf8dgvCl1P5yxxK6E6PZStBnWFZSUkHWNDUg5
	 Jda26EgmUs84WxiM5O3QfaVgqJPhr7Q2mwv5SBEMM3UW3rFQznqQSD4ab7Yhi90VT2
	 V5Qx0fmoEBpG2zcwVq2IZEQCvvKCyIJBs50TCJZ7bovJ4nySpQ+u2JZHBKbPYOQznr
	 sI4TbKBcqr/x40I81GJMn7xP1i4TB2Vx0wj2hQxPskE9TVjmRlpAsKzyH4tY0HdWX/
	 WMwi+ft8Vn/Dw==
Message-ID: <sashiko-outbox-279862@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] usb: xhci: sideband: build sg_table per segment and
 check dma_get_sgtable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219221742.25540-1-davemadmaxxx@gmail.com>
References: <20261219215059.23525-1-davemadmaxxx@gmail.com>
 <20261219221742.25540-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 22:26:44 +0000

> In xhci_ring_to_sgtable(), the pages array is sized to
> PAGE_ALIGN(ring->num_segs * TRB_SEGMENT_SIZE) >> PAGE_SHIFT entries,
> where TRB_SEGMENT_SIZE is 4096 bytes. On kernels configured with a
> larger PAGE_SIZE (e.g., 16K or 64K) and rings with multiple segments,
> n_pages is smaller than ring->num_segs, causing the loop writing
> pages[i] =3D sg_page(sgt->sgl) to overflow the allocated pages array.
> Even if pages[] were enlarged, passing an inflated n_pages with a
> smaller byte size to sg_alloc_table_from_pages() can underflow the
> remaining size and lose per-segment page offsets within a larger page.
>=20
> In addition, the return value of dma_get_sgtable() is ignored. If it
> fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.
>=20
> Allocate the scatterlist table directly with sg_alloc_table() for
> ring->num_segs entries, check dma_get_sgtable() and seg_sgt.sgl for
> each segment, and populate each entry via sg_set_page() with the
> segment's page, offset_in_page(seg->trbs), and TRB_SEGMENT_SIZE length.
>=20
> Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secon=
dary interrupter entity")
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219221742.2554=
0-1-davemadmaxxx@gmail.com?part=3D1
