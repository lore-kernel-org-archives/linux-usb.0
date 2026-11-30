Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035209;
	b=VeAK+rYqr5KAOYxDk9Utmyx/vkt2jq6nUXkaCDMNw8j1UviRIdi9VTenf2sqGfO0BHnX
	 6EYH6MamQckakN3fEvGsDDqTHlRPQnr583gfUwUYy6ivCSEgOlx/55yCnm/yM+iiRPQox
	 F0BwXG+d3EpjRYczlgB5fOicKUg7zu6tZS2e2lyjlzSR8l/sQL5eXGOUbHR7y8djPqjHs
	 unFi3cBPbwJ5/Or8sEpIUppPDLlkm468dfSHiV0L3TZ/nNU9/aAXcd8+3AGdq8iHJkR0M
	 PmRyDow/Y+KUbEj2J3o9n17XgvHX1Zgr7SbC99gJNIT7x2LxOFs9ne8KBN1SOQIPrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KnPOkntrksBj/qo1YBXSZ8nxSrYq/IzqG8uoD5JCK/U=;
	b=IJf4Xtqnb87I/M8UzuF/+qIWzMO8ymGOCvseCwtPTtwXfVjrzBKC4qUnm9g4mDSIxuB9
	 vqwCqntJ7vOz3ArGm7HrMisDdHRWUtU5Lsm+OC15HPyHrUO3KByUAsjD6XJm3Z9NmbcgS
	 F6RRiGEGQ98b/76Pp8JLWil3k/jz+AjOBhwPE2ATzO1TyIk143MBDtkh6aRC22zmIYXef
	 8qZP7DTSOX6rNmizHAzOgYvXqYBohIMTw42YsqySMQOxQCbt/48K0ZUEsqEbQoqAGmn7x
	 jhm4a3ZjhNcf58HU+itfecPdpAvcsSHnS10Ph4c5KuRS8vEF5yP75y4SoWjLkUJFBag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOnJEdcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818B0606A31C
	for <linux-usb@vger.kernel.org>; Mon, 30 Nov 2026 10:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jOnJEdcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9442E1F000C1;
	Mon, 30 Nov 2026 10:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035208;
	bh=KnPOkntrksBj/qo1YBXSZ8nxSrYq/IzqG8uoD5JCK/U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jOnJEdcmZj8qwWYc7Puk3EAVu6mBAe9AtKi4XKADBMLStSrmhq9QQZetZppQn8vme
	 /ZnuwCOU87+hMDuJGmyYbaSp0lxokEbGWD/26uQ842mdDlHCNvp3RwMksh5lDn0ysW
	 2JJpKRK4q7wKsIklk9NutQ3jBSXCT3r4q4gQe3itVXlrydFL+8+XO9xxMqD5Kgdc71
	 9g8La7fa/3axaxsYWUJCciCxvX2jZhoCl24TFAZWA7eHF0H4HUl/KmB1BDfb5Qu4Dg
	 M1ETprEk8O+J94+dCgFbjK0KzmqS7s6CsdFXBAEgbUy33moI3MyzDzLsdmjrBi0iQS
	 X4S4SAJCaFa0g==
Message-ID: <sashiko-outbox-240873@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] usb: gadget: r8a66597-udc: recheck ep->queue after
 reacquiring lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261130103438.1384118-2-zihengw03@163.com>
References: <20261130103438.1384118-1-zihengw03@163.com>
 <20261130103438.1384118-2-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 10:40:08 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: r8a66597-udc: missing Fixes trailer for
  transfer_complete() fix
--

commit 3db6fa5568a80723302de3c2c0e6ef4b095fb055
Author: Ziheng Wei <zihengw03@163.com>

> usb: gadget: r8a66597-udc: recheck ep->queue after reacquiring lock
>
> In transfer_complete(), restart is computed from !list_empty(&ep->queue)
> before dropping ep->r8a66597->lock for usb_gadget_giveback_request().
> While unlocked, the completion callback or a concurrent r8a66597_dequeue()
> can empty ep->queue while ep->ep.desc remains set, causing
> get_request_from_ep() to pass a bogus pointer to start_packet().
>
> Recheck !list_empty(&ep->queue) after reacquiring ep->r8a66597->lock.
>
> Found by LLM-assisted static analysis and runtime-tested in QEMU+KASAN
> (null-ptr-deref Oops in start_packet() before the fix; 0 findings after).
>
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

[Severity: Low]
Since this fixes a bug in transfer_complete() present since the driver was
added, should the commit message include a Fixes tag?

  Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support=
.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130103438.1384=
118-1-zihengw03@163.com?part=3D2
