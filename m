Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084194;
	b=UPjTMPehz4+Th5gl/Bjvzqy/csd3aiNtO2XW55xQ1cyEpL3gDP31bgmkkqRdlLpvXoID
	 esrMntxvr1gD1EP4clWJ6OIQjEIUSmC0xwCpZQQsKVof2pBLxnLGHZlO4T9bIkaeYFGlE
	 840DPBT82CWmoXA1PqdDwdV6+NR7flrZNDdGJaCctr6Y4QqkFmTuaIDE/4IMjLwyzDg5M
	 Vmu4s3tK4iudJh++wtgxchlVB8tHTclsszNX6fAJsbx+74xyY1qfd518IV4CiTzlJq375
	 lwX3fJHBSE2zu9uSbXyyWxlaFfVaI6EHuxN/HKY/6Bq8jZtcu2eI5toqU7Hfv5kEsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084194;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1y7i4tivnloFnrz+OnLhxW/3Ga0xBaiopveOc6JlFFE=;
	b=sa9bWoAEikVeIjeti/d6OzdRA5Pswt2C2M931416E7fnWuPj9nXR3kmV+KCskjTxTwqz
	 uasTGUFJ5GK8F1bcZkBCXen7JjXjUqyGs0Knn0EwYrEcEmPP9wZkbyGHGWejeuhukTYyV
	 sIslI3jc7UIsIktF9GyIExlnVJQgYn9yfCutf8cvP4Fe93GhxeJzQyjYdLyVKwoESGdEd
	 WXUb//qb9EBp+K7xt4zykjYhtaPMsbrJanOS+EsvbS58xOIDiiq+ubyN4E0q6yf0MFChp
	 2ovB7qzKTpTzf57eg2ffrd+0v35R4J3wIZHWJnB65HgrMLngo59mjEmb4l1vTvB/lEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ASV/cYMa";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C3DC606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 14:03:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ASV/cYMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4819D1F00936;
	Sat, 12 Dec 2026 14:03:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084194;
	bh=1y7i4tivnloFnrz+OnLhxW/3Ga0xBaiopveOc6JlFFE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ASV/cYMa5/Zo0Dc4/robr81V1lXZyDKhcZCKt4+yp/TabIQxVXnvhQlyfYBD4u1PW
	 nwQ7R1Ha2AOC9Le0Iwm4uvB+wrR1NJ8xENE28Aou+oOAuCpM/1ytGjZg9cxjVgCfsZ
	 TqPgYZm2SEyvsCqJaWrz6HIGdKM4NIa9MsPfE1y565bYOlI7hfpUaPkXLNY21cmdpC
	 UB2piQFoM9e/0q/3B81Yl0OS2FBZzczb2WXPLBTneQK2YQ6c8eGuoMW/3t9AGCfe0W
	 prNpVsz9EvdXYP9q22qD4zHG2DmJBbYE8htYIG1xgP+wFtDc8ALaWm5lWvn7HEr78P
	 JVI0IisHM7xig==
Message-ID: <sashiko-outbox-265625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 4/4] usbip: stub_rx: reject negative lengths and
 SG on control or ISO pipes
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179705376185.2692759.6061876429070642471@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
 <179705376185.2692759.6061876429070642471@proton.me>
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
Date: Sat, 12 Dec 2026 14:03:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
--

commit b1b1efea4fa10760622a729415d18b391a692155
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: stub_rx: reject negative lengths and SG on control or ISO pipes
>
> stub_recv_cmd_submit() trusts two peer-controlled CMD_SUBMIT properties:
>
> 1. transfer_buffer_length is a signed 32-bit wire field cast to unsigned
>    long long. A negative value becomes a multi-exabyte allocation
>    request and triggers WARN_ON_ONCE(order > MAX_PAGE_ORDER) in the page
>    allocator.
> 2. USBIP_URB_DMA_MAP_SG is accepted for every endpoint type, whereas the
>    USB core supports scatterlists only for bulk and interrupt pipes. On
>    isochronous pipes usb_hcd_map_urb_for_dma() hits WARN_ON(1), and on a
>    host controller without SG support the SG-split fallback allocates
>    URBs with zero ISO descriptors before usbip_recv_iso() writes
>    number_of_packets descriptors past the end of urb->iso_frame_desc[].
>    On control pipes xhci_queue_ctrl_tx() ignores urb->sg and programs
>    the data stage with the uninitialized urb->transfer_dma (0).
>
> Reject negative buffer lengths and non-bulk/interrupt scatterlists
> before allocating stub_priv, and pass __GFP_NOWARN for the peer-sized
> buffer allocations whose failures are already handled.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: 4d7b5c7f8ad4 ("Staging: USB/IP: add host driver")
> Fixes: ea44d190764b ("usbip: Implement SG support to vhci-hcd and stub dr=
iver")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required by the
Developer's Certificate of Origin before a patch can be merged upstream.
Because it was submitted anonymously, a contributor or maintainer with a
known identity will need to adopt it and add a Signed-off-by line.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179705376184.269275=
9.3157093445238577862@proton.me?part=3D4
