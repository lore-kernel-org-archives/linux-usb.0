Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797083961;
	b=KG/kdX9+JM/9xgeM0AGMNp+1BkWYiRLnutPuOyvwkBohNhnLlu8Z3qX6njgeqSy0j6+k
	 fRF25081IXWjnDZAbDZowe/0Ngo7+GuGk16sQwQVIf21cxoJ8z2Kr4+etVcwLZe5ZoNM9
	 3yeY3eCyHQgwr2ZDYtaNxPqOKkvOxTfWDGPdjmlKShsHPpPx+cUKFBItXSXB529l6L1x3
	 p9ZK3WDtAv/WyMsYIrLMnidHBW2cnrU1Kf6MZgqCQiNBCl1CleBG98zNP8pyaBsRXHmT8
	 SdCt7Eh0hvxbjBtqcnocC+74c/MvB52sPKtzAWFyLW4qofyQYlnuV2JYKXigvJwICtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797083961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hpLcizmHRJyeY9mRgGJVZIj/4gYd18GHGPRFXu0CDHo=;
	b=lyn5Lk8sOXO8S8StZknnl3kuNRmwcBxvfGklPOEW4z9Wg6Hc7ra2U6jEnbKYmqM8im5X
	 fSLsth7FbA0exlHh8NL9oAfvhtghHqtx9bx+chabyAPPeOpTQ5C3z6tfWY1f0J7Uj9+vU
	 iECkdBq2H90mz9bytfpSxVrAs7G32+iDLfRytGqgCEg+TGRjrStbNa+z0G1uklgL4mnVL
	 dfQG2Bh7aWoZQ/AfawW0UD2KdKZwSpTGKR1i+1Cv+wNHcbkMwUintQ5pHzjv0s93shS1U
	 EADMUnXA/mOh7GiY/Pn+Uk3wU4ml0XB3pK75eNVDU23U5Kh1tLthP1bSYHiIRjSDhtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuYuATRa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86BF606A31D
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 13:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuYuATRa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A2B31F01562;
	Sat, 12 Dec 2026 13:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797083961;
	bh=hpLcizmHRJyeY9mRgGJVZIj/4gYd18GHGPRFXu0CDHo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuYuATRayxTQo0haqJkFe6OOE0hFD+vzkaS1vT/J18o4QKIftlKZ4NZmPODDIZ+e3
	 OHZWk075nQM7gPbmJpyPCqrHOQORwjBeEGS1Ob7sBVWeTaqxv5x3DHCHrdRb4uxHS+
	 cOJM7tQ/jg/mfhFMJ0akedSSSszQHlpZhMjQ87zsQrPYSjf7Hmg95NFoWAXbu2YPK1
	 XdlQbIBWJY3p902uh++3qmROy3m/Zrf/mHOvxcG25vvXX8zDpoXBugUykHcfKPsy0X
	 NZmEMwtWDkSThR7eDW0158vQ5bc48R4+n3vzc32krUTKdh0Gt8ri2iRyixg2grdbry
	 r3bQFoAdiuRiw==
Message-ID: <sashiko-outbox-265618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/4] usbip: check unsigned actual_length bounds
 in usbip_recv_xbuff()
Reply-To: sashiko-reviews@lists.linux.dev
To: faycalbaklouti <uugzozefng@proton.me>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <179705376184.2692759.13853311659728962796@proton.me>
References: <179705376184.2692759.3157093445238577862@proton.me>
 <179705376184.2692759.13853311659728962796@proton.me>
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
Date: Sat, 12 Dec 2026 13:59:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usbip: missing mandatory Signed-off-by trailer in commit
  message
--

commit 6966f12e6e96d56d4476421bec795bd3fbaa27c7
Author: faycalbaklouti <uugzozefng@proton.me>

> usbip: check unsigned actual_length bounds in usbip_recv_xbuff()
>
> struct urb stores transfer_buffer_length and actual_length as u32,
> while usbip_recv_xbuff() copies them into a signed int before checking
> bounds.
>
> When a USB/IP server replies to an IN URB with status 0 and a negative
> 32-bit wire actual_length (such as -1, unpacked as 0xffffffffU), size
> becomes negative and !(size > 0) returns 0 before comparing against
> transfer_buffer_length. Because usbip_recv_xbuff() returns 0,
> vhci_recv_ret_submit() skips its error path and hands back a completed
> URB with status 0 and actual_length >=3D 2 GiB on a small buffer. On OUT
> completions, usb_pipeout() also returns 0 before any actual_length
> check.
>
> In addition, the error path calls dev_err(&urb->dev->dev, ...), which
> computes a non-NULL invalid pointer and crashes in __dev_printk() when
> called from USBIP_VUDC because alloc_urb_from_cmd() leaves urb->dev as
> NULL.
>
> Compare actual_length and transfer_buffer_length against INT_MAX and
> against each other as u32 before narrowing to int or returning early on
> OUT URBs, clear urb->actual_length on the error path, and guard
> &urb->dev->dev against a NULL urb->dev.
>
> Found and fixed with an AI coding assistant.
>
> Fixes: 05a1f28e879e ("Staging: USB/IP: add common functions needed")
> Fixes: c7af4c221878 ("usbip: vudc: Make usbip_common vudc-aware")
> Fixes: b348d7dddb6c ("USB: usbip: fix potential out-of-bounds write")

[Severity: High]
This commit is missing a Signed-off-by trailer.  Under
Documentation/process/submitting-patches.rst and the Developer Certificate
of Origin, a patch cannot be merged into the Linux kernel without a valid
Signed-off-by tag using a known contributor identity and email address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179705376184.269275=
9.3157093445238577862@proton.me?part=3D1
