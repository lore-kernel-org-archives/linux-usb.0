Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321546;
	b=tH0XKg9IdbNoUhsmtY4QV34fV7Tw7k/uivoc48iB8fCKF7tt1sCPK36ETdZejVu/7r8a
	 JTIFCgp8k2WwpGux+5m3Ihox0aiBbopUJOrETbK2CfazngzX/en6lrxztGQ2ic4Oh1pzB
	 qwe/6vZ4v5wWd6Nisdx3lyMrq/n6wT0cunMAEovqq7J4djMSNgIWTWTPf0LAANsYFN/pF
	 5CWqzj7iB3XYpF0SRN60unybsNfCuCfLKTRFC02jrVGEJZmB+4SSxI/j3y1InlxEHkURC
	 dZAeYhHSL0VO0L3qnJZGj891GE2cf/jV2VTVwuIseXTAyI0cbgVRl+kOfzzNzPostdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kAfB7mjlgqUjfXaaOPC83mHizur2UMzgInn38+qirMU=;
	b=ZtuIUYjPRvkZMyDXy0bLYcbCZvtl0KALbkqjOBPVgjHIIx2ePXfn/TSRUzcQ2PxX1y9j
	 GHr8niYHNkUIpS0qRbhHCV3mt/eI2pjpF2Y8QAe1610Vk0WDdt/ae4/OcE3geCX3KMydU
	 pxOuX1c9vMPBFOzvqTQjiCsoPMyl7h7pL0P6e8/7BkC2iFdoP05UqTdRGNcXJRG9ZQD9I
	 Eg15tb0R8LWQ7x74rrE3JEDIvh3gCOvzapgL1kxHLULXt+pWOoJsSjAvPtBAnJLrC3HPY
	 FF1txNynDpUlX19L5RAT2gaEE4B9ukpEayR9Kz7bGdHUopyut4/Ox9lnD6YEewwRBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8EtPMjC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A772B606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 07:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W8EtPMjC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495AA1F00936;
	Tue, 15 Dec 2026 07:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797321546;
	bh=kAfB7mjlgqUjfXaaOPC83mHizur2UMzgInn38+qirMU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W8EtPMjCds752Ds+4F1zufVxSRd8XlFRS5zOR0/iQAVS9ebw6nOohP73dN0sUft55
	 9uxAc4nHgxuNY5cHnZs6E4hm62QgJy+Np4XKyOAY13uf70fNCnM7LfnhkbMNXHYvgu
	 cmjjiBMHMvxg6sRaV+dZWmNJfoFeJY00/9mvEm4Gi95PoVh5ODcGaSP4S8dSPAc6uu
	 NUakMd5KZDaer+lzbEgZPzTLkybrJ5PH8Z8etGv7EDmgj25PCc+6N2KsCTKds2XJS4
	 YiqgvJxmFQpnR+MmDtUyHVQwwFpFP+jZLyATb8BLYCMY/B1mFsF2ZeKUzVkGGC/m4y
	 bPc+hc7fpG7/A==
Message-ID: <sashiko-outbox-270151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] usb: gadget: uvc: resolve linked string IDs at
 bind time
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoli Zhang" <26031212468@stu.xidian.edu.cn>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261215074701.2410546-3-26031212468@stu.xidian.edu.cn>
References: <20261214152141.35250-1-tkdkei@outlook.jp>
 <20261215074701.2410546-1-26031212468@stu.xidian.edu.cn>
 <20261215074701.2410546-3-26031212468@stu.xidian.edu.cn>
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
Date: Tue, 15 Dec 2026 07:59:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] usb: gadget: uvc: missing Fixes trailers for cached string ID
  bug fix
--

commit ff3e4761333c748992bc70e9bf5ded6ff57df8ec
Author: Haoli Zhang <26031212468@stu.xidian.edu.cn>

> usb: gadget: uvc: resolve linked string IDs at bind time
>
> The UVC function and its extension units cache the IDs of linked configfs
> strings. Those IDs can change when another string is removed and the
> remaining strings are renumbered. A later UVC bind can select the wrong
> string or index past cdev->usb_strings.
>
> Store pointers to the linked strings and read their current IDs while
> binding. Protect pointer updates and use with opts->lock, and keep each
> configfs string item alive while its link exists. This prevents stale IDs
> and dangling pointers when links and string items are removed concurrentl=
y.
>
> The pointer-based string-ID lookup follows Vineet Thakran's UVC patches 2=
/3
> and 3/3. This patch adds configfs dependencies to keep linked string items
> alive until their links are removed.
>
> Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
> Co-developed-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>

[Severity: Low]
This looks like a bug fix for stale cached string descriptor IDs in the
UVC function and extension units.  Should this include:

  Fixes: 08ddd71bf020 ("usb: gadget: uvc: Allow linking XUs to string descr=
iptors")
  Fixes: 9963f7440f40 ("usb: gadget: uvc: Pick up custom string descriptor =
IDs")
  Fixes: fe625755370b ("usb: gadget: uvc: Allow linking function to string =
descs")
  Fixes: cf13d6e4a9aa ("usb: gadget: uvc: Use custom strings if available")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215074701.2410=
546-1-26031212468@stu.xidian.edu.cn?part=3D2
