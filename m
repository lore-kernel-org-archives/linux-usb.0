Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131609;
	b=Hg2cXmP95z68iwqut0/y7F3vzP/FIHc/00veVj3tV9EFjn3EYekP5Lq4pbRFYHDUXnl3
	 wSaNk02unci/JTFeS5v/ZyFVVmjyuE4AoObPJTxqNv0jlpdrb+J/rXkmLZohc6CDZUarG
	 ZfSsPH6ZDx3Ht1ERMLazECxoLkFQylMw6u8xPSz21sh9p2KJjW1KpvyhVO4xU3GNK8ms+
	 9vsr0yMnbuImimvuYdMfpv1wcjBVUftLOiBR+Tadq9SbotGRj5zFoppy3Ejkojv2Qnqug
	 CVBG0R4oPZYGm31kzkN/GuOj8B/A2GTXfHtiJZrlSzZTtMQ894SJRX3jqavtaaUuNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131609;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=SxGrBKKZ7vBRl8yEGp586hNk9v5vU6/Q7qj/gtrjOQQ=;
	b=4w9k4VVHjDNVWwRw11pxe6hwC6w4ZD3nTlPYgdJkBd9wJGhseMbg+dPznIaRU08Iqh49
	 D4yqjLstVyrQiAN4uzebJQfjM7++fJcOPeEO7juMPDNU6kmYhEhusYUA6DlVmyk9+9oeH
	 ST1QIwz6d/cLtOBm1ELyaIX8TNTsJciWz9Bs4am2ije387Md+6IaTKIBA0o0WCE3Po40t
	 sUACqxs6A1mMGxSbP1dB3aKBi5H0R+JUI57q5zZAds7Gy+9zyJrGLHBB95ds5RTg8jhCZ
	 AwIvodRRM5nN4yY6bi4Z3K4kfaGHfTDp9VrAXdNOdnJp38diKtSUtOs/wrcEeXajFJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbJ8Bhgm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CEA0606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 13:26:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbJ8Bhgm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84681F000C1;
	Tue,  1 Dec 2026 13:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131609;
	bh=SxGrBKKZ7vBRl8yEGp586hNk9v5vU6/Q7qj/gtrjOQQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kbJ8BhgmzdR9pDy6NcxRbZPBx885Hvab9gFqtPbz2k50O3ySAz+Sya46mOO6EX7hp
	 hYDkzTm7RV9c/tz1A+9VEzLuCsIseuMlUktV6dqWtS3qnW4N/Dk/iA2pPyUWCgTP3V
	 N3O/raTZrCxpGn49KmmEPpWn7FjJzo3RMIvJieuNg00IUr+ZqA7x+WPBsyPOIanCCq
	 JHidUdK9vIUpNxibUtV36z9DwRp2YBTb0jeFdq2JcjUc0/jvGoQn01r3sGJE//p2oR
	 +FuAztsCHpNo9BdaiOZeQBnIfEzNSogQIsyuMGUNIDCR/2TeTqbrEMfkfn5JCdxV3m
	 /tDx+amDDfVEg==
Message-ID: <sashiko-outbox-243395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] usb: gadget: fsl_udc: Fix resource management
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201131501.3418743-1-fuwh1120@163.com>
References: <20261201131501.3418743-1-fuwh1120@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 13:26:48 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: gadget: fsl_udc: Register IRQ after allocating..."): 1
  related pre-existing bug noted

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201131501.3418=
743-1-fuwh1120@163.com
