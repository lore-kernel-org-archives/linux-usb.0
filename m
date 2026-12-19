Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797716470;
	b=AMvxcylmua50fuiPouJEqBvkKdkVRmUT0+MEuZmUNiUwBy7dhxoariaXk4svyxT78oM3
	 +jUL8r1NJnUShzndK3cB6QytLmdg6o8TnnPBzjbTRa1NpFbRGwKJ5k6Z5NvVaRGCVSEvt
	 OlhbKe7mbYen53VNOaLwL+ekhij0H6qr8Fq/Mh779DhYzEw9nkHcPIuasnnLhUoD/LJdp
	 8remBkGGwv8uYh8/pi0CzvPUyIRf0/bDgzBXrwEqXN9DE+5QmqO1ZY9hALE3u4mW8AOg5
	 mx/MUXsIG+rxG3Oj9WKvtyckpCrNGe/AMvRtYo3AXb1VJ422FGYZJ44gIlJZgfUqrZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797716470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DpzXjSf40U7HbSeSIHDTjOPjcgj7ZbWUWB2D3wFVSvg=;
	b=SpnRt9r67rzke2lCgk2udGfYSr9I3j2KIUS6/7Ac3xbfasxHKMioVummAw9cpOCA5V8n
	 h5cf8yw0prNp/jMo5pHnNGJB12lt8o4vPlPuoMXbqLwpR+EPPlO9K6kU2SQ/srzEZbxmz
	 YAiJk99p2WipB/i98vFVqfWlmYt2G5uMhMakX7xsAn3EyIlmDfjcbdGTSg4znHasjBXKG
	 my88zvKa1HGDtDXPJubQV85lvmGKFkcYbf8Ax57cgELO8ujIMvKzvNe3fcyWYP8DMU7++
	 J0vL/ZEPjoRXK3qH5qpineaLD0wwjMLEEBLFq2XlI+hTmqkWilCpQmvJBvaNPeJzbhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWvLWwub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CAA1606A32F
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 21:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWvLWwub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BF511F000D9;
	Sat, 19 Dec 2026 21:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797716470;
	bh=DpzXjSf40U7HbSeSIHDTjOPjcgj7ZbWUWB2D3wFVSvg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LWvLWwubv8K6SY2K4VkRZu/IE42y7HmoDB0ub+5KQeRphTFMrMspq0CK+vSETovsD
	 BX2XuLcKiX570v4e1wk3wxq/82NEedjEy2dsNqc1IfiVyF+uyBLWurS+hO7raaEX+l
	 pQvVo7n4qionL9/jc4Ve9dXR9yXQ19xxPNVYQE+DqXvTevZGGlP8Dhs1FB4pCiYW2d
	 uInDTeb31Q4Ww0vQ8VeyEoBVdLsbsmu0nXJKeUPzIMBFWvbaYruOtivMlBBh86UuZi
	 7rPya55TNIyVKaStmaQMIR26deUh08gzWh8aeRSF+L0R86S7UZdGs8vRiemBxvUiQr
	 KIQqx5QO9SZkg==
Message-ID: <sashiko-outbox-279837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: xhci: sideband: fix OOB write and unchecked
 dma_get_sgtable()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219213003.21882-1-davemadmaxxx@gmail.com>
References: <20261219213003.21882-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 21:41:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] usb: xhci: size underflow in sg_alloc_table_from_pages() via
  inflated n_pages
- [Low] usb: xhci: missing Fixes trailer for xhci_ring_to_sgtable() bug
  fix
--

commit e83166469c4fc29f87f76bcaa6766fad7db9a8cb
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> usb: xhci: sideband: fix OOB write and unchecked dma_get_sgtable()
>
> In xhci_ring_to_sgtable(), the pages array is sized to
> PAGE_ALIGN(ring->num_segs * TRB_SEGMENT_SIZE) >> PAGE_SHIFT entries,
> where TRB_SEGMENT_SIZE is 4096 bytes. On kernels configured with a
> larger PAGE_SIZE (e.g., 16K or 64K) and rings with multiple segments,
> n_pages is smaller than ring->num_segs, so the loop writing
> pages[i] =3D sg_page(sgt->sgl) overflows the allocated pages array.
>
> In addition, the return value of dma_get_sgtable() is ignored. If it
> fails, sgt->sgl may be NULL and sg_page(sgt->sgl) will dereference it.
>
> Ensure n_pages is at least ring->num_segs when allocating the pages
> array, and check both the return value of dma_get_sgtable() and
> sgt->sgl before dereferencing it.
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This fixes bugs in xhci_ring_to_sgtable() introduced when sideband support
was added.  Should this include:

  Fixes: de66754e9f80 ("xhci: sideband: add initial api to register a secon=
dary interrupter entity")

> diff --git a/drivers/usb/host/xhci-sideband.c b/drivers/usb/host/xhci-sid=
eband.c
> index 6f7712f950331..a7df686ded797 100644
> --- a/drivers/usb/host/xhci-sideband.c
> +++ b/drivers/usb/host/xhci-sideband.c
> @@ -28,6 +28,9 @@ xhci_ring_to_sgtable(struct xhci_sideband *sb, struct x=
hci_ring *ring)
>  	dev =3D xhci_to_hcd(sb->xhci)->self.sysdev;
>  	sz =3D ring->num_segs * TRB_SEGMENT_SIZE;
>  	n_pages =3D PAGE_ALIGN(sz) >> PAGE_SHIFT;
> +	/* Ensure one page entry per segment even when PAGE_SIZE > TRB_SEGMENT_=
SIZE */
> +	if (n_pages < ring->num_segs)
> +		n_pages =3D ring->num_segs;
>  	pages =3D kvmalloc_objs(struct page *, n_pages);
>  	if (!pages)
>  		return NULL;

[Severity: High]
Can raising n_pages to ring->num_segs cause an unsigned size underflow in
sg_alloc_table_from_pages()?

Later in xhci_ring_to_sgtable(), sg_alloc_table_from_pages() is called with
the inflated n_pages and the smaller sz (ring->num_segs * TRB_SEGMENT_SIZE).
On a 16K or 64K page kernel, xhci_endpoint_init() allocates 2-segment rings
by default (sz =3D 8192, n_pages =3D 2).

Segments carved from xhci->segment_pool either share a struct page or sit in
non-adjacent pages, so sg_alloc_append_table_from_pages() does not merge
them:

lib/scatterlist.c:sg_alloc_append_table_from_pages() {
    ...
		chunk_size =3D ((j - cur_page) << PAGE_SHIFT) - offset;
		sg_set_page(s, pages[cur_page],
			    min_t(unsigned long, size, chunk_size), offset);
		added_nents++;
		size -=3D chunk_size;
    ...
}

On chunk 0, chunk_size is at least PAGE_SIZE, so size -=3D chunk_size
underflows unsigned long size and gives the second entry a full PAGE_SIZE
length.  If the two pages happen to be physically contiguous instead, the
single entry is capped to sz from pages[0] and silently drops pages[1].

A sideband consumer walking the returned sg_table then gets corrupted
mappings and may expose unrelated dma_pool memory to the offloading
peripheral.  Allocating the table per segment with sg_alloc_table() using
each segment's page, offset, and TRB_SEGMENT_SIZE length avoids this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219213003.2188=
2-1-davemadmaxxx@gmail.com?part=3D1
