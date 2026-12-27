Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396370;
	b=B5MgkB4eoVd5gk3QdHDv84ahMSSA344gnZHldUmcEXqLc/0XH1f6DlmUB85bj5IbTHKy
	 uxgdbSQb1aaDZESTghvo6jfcwAoQi8F0lErayxACpkTs6VeRYrMtcrjPoM6FhF49dvd7P
	 ZyBE1zM3COY7lD3xb4S3+qtjxzV6Wbk+m9SnwMCHp55SAQFrSVlVCDS20ngPsWs3/LC0L
	 teBDNYtOpisPczJhPq9f40UrIoWEk1pDelLgrlFf2ysKj9WrjqqWPx6nrri1qfwdh62Gt
	 +gxAHt4sbRqh4rAHzuv9cXLYCSPgmMOHaF5Wc2ya4xPzDjdcrpbuhxsjPbOafP40YHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396370;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2XT68n1dfvhUOe51fnvmCHUbc+xrlBdQVnZNdnFfIM8=;
	b=EkJhY076duzTvI2qwQpDLKGcOypcJR6BbXlSQsuDoAPyPCZ776G947motdkQ3OHmIFFr
	 ujvX3rzP3HXP323H4WXb6wgVgMDk/dN/O2oj+hNImH6SfFNtbdlaQxh8xtTfFrq/bjBeF
	 RkWh3FkZwA58JXmtbRGN0XA1M3lJRvgWjmNcWaOEGM+oEiJ5o1lC8R3iAV+gjs4cq7HOk
	 nPM1uxXcB+U86RyCHD+9G+GyPblQjNgdGebhqRkkm0rlURAZjnitEKbtk82UF2/3vTlRj
	 OpBZAzmPTfowwoHLzfgC2a+V0joGh6Ou3ijyP5HoSzK519nZDAle5n6PeAGUzQsOcbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bH/UxB3D";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C447E606A31A
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bH/UxB3D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B1081F000D9;
	Sun, 27 Dec 2026 18:32:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798396370;
	bh=2XT68n1dfvhUOe51fnvmCHUbc+xrlBdQVnZNdnFfIM8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bH/UxB3DfsglIV1onFAxUHkW3r7/mf6H7SdhDF45PR1pmnJbHlGErTDyxotzTJwu3
	 hL6F5c55TUEvgWTZaojgFFuoLx+jqKBw+i0uz7yecvwvkMLpB0VWW16JrllXqVKPCb
	 cgLvY4oOUTk7vWVoor2StPG/8ztQWS5OVNg51oh47YTzYAPC3q9AsZ74y63StBOxwv
	 cHq7FH//XbxO8vEoEJ4iVMZDnuZc1Sngkyge296yEQEYk2DQITpF2hKlJ+pwZEu3Xw
	 u9s8XRAbx74pqc6/kWQ9EZ/7YqG07/vL2vs5uBK4Qgh6BqgqnKYWstZRSCMYD39Uwz
	 LtFJcW05UikBg==
Message-ID: <sashiko-outbox-289747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/2] usb: dwc3: gadget: fix DMA mapping leak of
 requests without TRBs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Faisal Hassan" <faisal.hassan@oss.qualcomm.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261227182300.1387428-2-faisal.hassan@oss.qualcomm.com>
References: <20261222142438.3231920-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-1-faisal.hassan@oss.qualcomm.com>
 <20261227182300.1387428-2-faisal.hassan@oss.qualcomm.com>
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
Date: Sun, 27 Dec 2026 18:32:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: dwc3: Fixes trailer cites cdb55b39fab8 instead of
  13111fcb0d64
--

commit 8d747a43489c75a459412c9fb4188efcaf95c1f7
Author: Faisal Hassan <faisal.hassan@oss.qualcomm.com>

> usb: dwc3: gadget: fix DMA mapping leak of requests without TRBs
>
> dwc3_prepare_trbs() maps pending requests lazily. A request that needs
> more TRBs than are currently free is left on the pending list, mapped
> but with req->trb unset, and is mapped again on the next kick.
>
> dwc3_gadget_del_and_unmap_request() only unmaps requests that have
> req->trb set, so dequeuing such a request, or failing it on
> disconnect, leaks its mapping. With an IOMMU or swiotlb this leaks
> IOVA space or bounce buffers.
>
> Track the mapped state in req->mapped, skip the mapping if it is
> already done, and unmap unconditionally on giveback.
> usb_gadget_unmap_request_by_dev() does nothing for a request that is
> not mapped.
>
> Fixes: cdb55b39fab8 ("usb: dwc3: gadget: lazily map requests for DMA")
> Cc: stable@vger.kernel.org
> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

[Severity: Low]
Does the Fixes tag point to the right commit?

At cdb55b39fab8 ("usb: dwc3: gadget: lazily map requests for DMA"), every
request mapped in dwc3_prepare_trbs() immediately received a TRB and moved
to started_list, so none remained on pending_list with req->trb unset.

That commit also predates 31fe084ffaaf ("usb: gadget: core: unmap request
from DMA only if previously mapped"), which made unconditional
usb_gadget_unmap_request_by_dev() safe on unmapped requests.

Leaving a mapped request on pending_list without TRBs first became
possible when TRB-shortage bailouts were added after mapping in
13111fcb0d64 ("usb: dwc3: gadget: Return the number of prepared TRBs").
Should the tag be updated to:

  Fixes: 13111fcb0d64 ("usb: dwc3: gadget: Return the number of prepared TR=
Bs")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227182300.1387=
428-1-faisal.hassan@oss.qualcomm.com?part=3D1
