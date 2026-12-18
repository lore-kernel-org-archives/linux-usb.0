Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579666;
	b=wsoDRkQvWHh5wsSGFxh0iAsHXvJtmZy6sv43ftWk1uhT333VkOVYdaqc2BtVtZr/7FY3
	 x7fUom7DazVoz8jAyh1hi7YcoCzxRsZ4kozp3QTw6Copxg3ejdDXTDqYN0rStyftpKous
	 krHPAdAfq7N2n0QRu1BnM73eCqxSFTqigAdOGynoRsciqXnRTsVc1287/O7t1KDtRxjWo
	 95fl5SvE5F6YwnnNrS/yMO2/fUczrf1DHKtdjKictSaQkM1Ijt2LnHFhfo/BKjDOCg2gh
	 JMktXar4VyHUvojeyad4UqrkCcX0ZOtwNeYRr/xXlsV+SSf3CpKXe1eeoVAvLDCHUew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XDcJuwI3XlLuvsYb6L8TaLzKZQ8TrjfYS0K9FmKrSjU=;
	b=yAWBLZbRxR6dwxmEOUBWizeGpUFYGQU1uXY7Abz1opI8fvKDxZwkab0QP9harEvr/M6B
	 XCafjMATBuAQJimoXL5zUShuWQgFxsb+t0XLSfnt2yb3GpT3On0O52NUpw4h6U4fHUVIL
	 PjWBTQzu+En6F9CoYogLsg2VpHVGUSkjDAn4Gdsk1aVb1LltntUUjZDFtXM+G7uZWGdVW
	 Gz/Sy4Vr1hdFnvZ/XfM/OyTODzs7ApyuXRfmmOfznAkDjsbAQ67yEjcIgYNyJlzGJXPDr
	 XW5MmwJ+v22du62YW9b7fAfV4j+26QmESKmThaOkieTcfXV7A8yYOOafV3NoDZPe0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5x0Qw3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E68606A333
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 07:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5x0Qw3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5758B1F000D9;
	Fri, 18 Dec 2026 07:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579666;
	bh=XDcJuwI3XlLuvsYb6L8TaLzKZQ8TrjfYS0K9FmKrSjU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5x0Qw3xM5F5+DerMYg1Lq9yxwdnLF+NJRYclqvvFIyETbiEEKqwkGSODjQqLjbzM
	 uqC9A/RSWOntQN8IfLAD81HeA8tPewdW4jDHcvS1Jm/jpGyJ1sy20EvhzENkSWJ5Gk
	 yKo4rtsV9wjM6PInkdnlYQvf1cV7nBDbzw9gX/BIRDD4YLrm7OUpw2eRWLlx0/KUPI
	 Rvcj1RmvsFylyZet0KhyD2UgDfyPYQZNqk1R/wLKWCr3iHupHrWuStk263CrAZshLG
	 9CM/lfk3uzqts80uUECgCv42qMaRjeIrnqh5IhTtnRidAFNpl7fWoW21UZjVZGt1cf
	 hzHrlE2lxRCyA==
Message-ID: <sashiko-outbox-276936@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb: chipidea: udc: avoid use-after-free in
 isr_tr_complete_low()
Reply-To: sashiko-reviews@lists.linux.dev
To: "William A. Kennington III" <william@wkennington.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218072732.3477471-1-william@wkennington.com>
References: <20261218072732.3477471-1-william@wkennington.com>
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
Date: Fri, 18 Dec 2026 07:41:05 +0000

> isr_tr_complete_low() walks hwep->qh.queue with list_for_each_entry_safe(=
),
> which caches the next request pointer (hwreqtemp) before releasing
> hwep->lock around usb_gadget_giveback_request().
>=20
> While hwep->lock is dropped, a concurrent ep_disable() (for example from
> driver->disconnect() during gadget_unbind_driver(), which runs before
> synchronize_irq()), ep_dequeue(), or the completion callback itself can
> unlink and free hwreqtemp. Once hwep->lock is reacquired, the next
> iteration dereferences the freed request in list_for_each_entry_safe() and
> _hardware_dequeue().
>=20
> Re-read the head of hwep->qh.queue on each iteration with
> while (!list_empty(&hwep->qh.queue)) and list_first_entry(), matching
> _ep_nuke(). Every completed request is unlinked via list_del_init() before
> dropping hwep->lock, and incomplete or failed requests break out on a
> negative _hardware_dequeue() return. Also reset hweptemp to hwep on each
> iteration so a zero-length control request cannot reuse ep0in from a prior
> iteration.
>=20
> Fixes: 0e6ca1998e4c ("USB: gadget: Implement hardware queuing in ci13xxx_=
udc")
> Signed-off-by: William A. Kennington III <william@wkennington.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072732.3477=
471-1-william@wkennington.com?part=3D1
