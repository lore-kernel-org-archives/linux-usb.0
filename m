Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798615366;
	b=HNreg76dBjjH9n1T8TfCkrhMCndrdf9dX02hzl4okWdXjAKvfEbsH5vHbn0RlHtom0b3
	 jYMYEpIxjhe8e+ejNwFetdMWsCHfjPDRHJPHKghfIUBpqHrDL2IT/R6DlPRg244NQv9FT
	 X/dixXVQyWcFAJujHia7wy5NWVgXPFYb65d94wa10D6WsG3x31zNGx34c0o/PogefmWsl
	 Qzl/QqFWSEiBYDwPrr3brm/nPF+i06cc69SeNomKLUtClUwAMxmd2OTomIr3PwGSu3ia7
	 bWjWfjNUVZt1Ct9WZLy9HDW84lBvFFN+QN3lNCRunmb2J/CPNQl18DcCd4B0kJatD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798615366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eR5MCxrhzR5LxpN3T33APS29N1IQY42Hd6LxR+UEJII=;
	b=C3MmS8Eui5iXJO6wWY9Kpa5Hp/0YSKxLv1pqd136S0preIxCSlOBBWUAF5VCEyF6qsbV
	 NOR/fCBhbW3Fd+14tWMLCVoThRHX3xLOheV/PfiGC6LWQugSPjTPv8dGrKUer0QOOl/OM
	 ixgqRsWTxHjn+MXeYt/SS3hAyPRptVTJH7JA1vJzHhJkVlJ5g9p2rApbrLE6+tWRWc5WP
	 m9F8M2maoH8Z9qohUYyRq5mfu0JlqJ6FeUSBmgy+wtbKPP0wA9yuekRvcnJAp97JMUuOV
	 emVwthaoNg1Wku/NsBv0Lx5OORCXvBUEa3afHFUyzoeQEaLg1a2dI/fSXZNsvg7P8mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHMrYU3y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4CC606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 07:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHMrYU3y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879521F000D9;
	Wed, 30 Dec 2026 07:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798615365;
	bh=eR5MCxrhzR5LxpN3T33APS29N1IQY42Hd6LxR+UEJII=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hHMrYU3yO/RBd7y6QjS1oFWuTGdRvJhs6Fu75dy3+R9jIua/XD13EtKuy8/Kc1C5m
	 RE96thfbQd6CIXMfqw2gl5SLFA3KV2WFZ0GYvnY+z4RpHr01KorZUXjuYrNvlnJa7f
	 DK5XkcKZ9z0fg8HzoWSBJg4PqIfnrr5/Tf/GCbPcfHGFnyiVjcmO+cju+kdBJM2B0W
	 Hso5N3842f3i4+ROaMbhTFyy7XUbejoFlCt/aMZSHAA3RR94pwvlh19+NDJgTmw5sY
	 b5qSWiXn7OtG5SGc+yUediZYEzsobvz8YbQKjEa/KmbNt7Ici+cUu2ia0kumeiOrGv
	 WXzCHqi8WjTDw==
Message-ID: <sashiko-outbox-292428@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: cdnsp: Fix mixed up num_sgs and num_mapped_sgs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Anh Nguyen Hoang" <anhnh.4work@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-kbug-l1231-v1-1-ae19bb1be64b@gmail.com>
References: <20261230-kbug-l1231-v1-1-ae19bb1be64b@gmail.com>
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
Date: Wed, 30 Dec 2026 07:22:45 +0000

> From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
>=20
> The queue functions walk the DMA addresses of an sg request for num_sgs
> entries. When the IOMMU merges entries, they step past the last mapped
> one, run off the end of the list and dereference a NULL pointer.
> cdnsp_align_td() has the opposite problem: it copies from the CPU side
> of the list with num_mapped_sgs, stops early and sends stale bounce
> buffer data to the host.
>=20
> Use num_mapped_sgs for the DMA side and num_sgs for the copy.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 3d82904559f4 ("usb: cdnsp: cdns3 Add main part of Cadence USBSSP D=
RD Driver")
> Fixes: 82b0417e4bfc ("usb: cdnsp: : add scatter gather support for ISOC e=
ndpoint")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-kbug-l1231=
-v1-1-ae19bb1be64b@gmail.com?part=3D1
