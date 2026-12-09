Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808103;
	b=Dvp1/PhOhpj90PC/R/ViOvKyIZzFbQL+7oazp/VSO7BQKVfduMYqGDsln1g1c4MtHpgE
	 2KZDVS8qQzHDoJgoImlxVb1w5iJ3NScxcNM0W6QCnD+UH/EcWLVjXCtS1ypYbgb5XWbbm
	 GLfRoMN8XHlDcghUozyDMS2ywbQL5oA+qJceN6ykDrnYK3TUJeuNfLB2gfOLC2WfJDEHs
	 LvJ3rcukikV2lFweG0U5ce+ggRZrOpphBZ4i8XL10f0mVpJbtZIY51pLwjkMSABeSIUCo
	 mhmKxNkhFK1y1BTAyfvfGHFNgaCa9oHCIEdyCZqZVQriDFc0eJr0TsSl33iQBDFcnYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808103;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VNlQCF2DXIzek166fyYKzR0Ibh8xXj7A5dQOsES9qoM=;
	b=hhg5UYf2i4x8cK1m5zWgV6Wp2ImsFR9WwUGbF+OnVxZdftYVDMdE1RbXGzElKHtxuOjJ
	 zEOJDacg5qy9np7elA10AXxMF0IWbRO4tfXxbEMM0VjeXkNwXrPbK/jbi/lzocrLMbrBI
	 RyapnRTqDzE/M8MoMJwTSM0ugIJLnZPdrBJBaTJh7kmqS78gP9lGb/yXumBmcD9GUjS7C
	 rSTxGQRIuX7P1Ag59ZrcclKZVeFjFcdOYB+WcIRR14ZRl60r15luhc4WTRs2nU22XJcy1
	 HDTlcK2HG6z5Qksh0g8CKmJGRu+/7dtDYoxXOHDRFN7hS1hS5OKv1VqT/Cs8FIon3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH9KYje4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE43606A32D
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 09:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mH9KYje4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C55351F0092B;
	Wed,  9 Dec 2026 09:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808102;
	bh=VNlQCF2DXIzek166fyYKzR0Ibh8xXj7A5dQOsES9qoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mH9KYje4ep2OtBWGbLDsanfHoobkJUqCGCynsc5zBDRXbJDvwpQdR8adRj1e0L+jV
	 05kMussJ7ac4Ei9IFEk+sp0ieO3SorQAFLGWUJtz3/Op4GS4tmpn+dQ1knASkNZ8lD
	 FRYxZ0j6LVbzrvI4At3J68SdhoOq2Y7RyoerYQypf6geLzA4478XQmVHPU1JAJ+/Tl
	 HK2lz/S2z8FmU5zGBqNVaw3AqHxH+jdEVFsW87Fm/eoyAQR+eTYw0CSHUsVQCNQmxY
	 l07skrBsK1Mx2Ouu+qq+cYwb6YIMxJuLIQxhyahtMVp9s7aPS3Lsf27UQstJccImor
	 2gwGUBCH7yebg==
Message-ID: <sashiko-outbox-258382@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] usb: gadget: f_printer: leave in-flight requests to
 the completion handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zain" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179680567992.1004.14262150868155534676@gmail.com>
References: <179668897404.24219.9430274615838262356@gmail.com>
 <2026120849-revered-scooter-2c67@gregkh>
 <2026120812-confess-perfected-e348@gregkh>
 <sashiko-outbox-255471@kernel.org>
 <179670987917.958.10145658306122598159@gmail.com>
 <179680185898.1194.13769482070931973403@gmail.com>
 <179680567992.1004.14262150868155534676@gmail.com>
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
Date: Wed, 09 Dec 2026 09:21:42 +0000

> This is v8, generated against 36727e33dc6a (master, 7.4.0-rc6).
>=20
> The reset change is as in v7.  printer_soft_reset() no longer moves reque=
sts
> off rx_reqs_active or tx_reqs_active.  usb_ep_disable() completes the req=
uests
> that are still queued, and the completion handlers return them to the free
> lists under dev->lock, so the reset only fixes up the state it owns, and =
it
> does that with dev->lock held.  reset_printer is stored where it was befo=
re.
>=20
> v7 had a hole, found in review.  With the drain gone, the reset's wakeup =
on
> tx_wait can fire while tx_reqs is still empty.  If printer_write() then p=
uts
> its request back on tx_reqs after a failed usb_ep_queue(), it woke only
> tx_flush_wait.  A poller that had registered on tx_wait, seen tx_reqs emp=
ty
> and gone to sleep was never woken, and no tx_complete() could run to wake=
 it,
> because the request never queued.  With q_len 1, it waits for EPOLLOUT wi=
th
> nothing left to wake it.
> [ ... ]
> printer_fsync() does not sleep until some later transfer completes.
>=20
> Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179680567992.1004.1=
4262150868155534676@gmail.com?part=3D1
