Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181626;
	b=Jw9ChYZUNwWOV7Qt16zrQK8UATBllmTBpBOAQxUoM9Djr4SKbemv1WpV++EOhm5cKrGH
	 0N6d6U4xBH+2srVmv6JbWnPpIEVO9vvbGWFqAbtKWh/HYJL6PK+kgn7ojbgB9YWqhvUXz
	 4e5NqF1oE8ujDA6HeLPCWDUO/LauDE7Dvq3In0VIQ9SHgs1DA2N36my9BV0ahc8no89U3
	 LGtQac9hnGDb+Y+ip9ZKQR3QoF5RhgS9OfTToxaUe7TLxK8NT2WhEGDL/ira2DfZ7bhqk
	 30bIMPVY9/scwWjQT1MpY8UnCymeBTVSyEB+7eRvH7nz7IFaIq4svPjXmVWYyuPvNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181626;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i0WW9vqHtUXxmrONFOJJ04+YSAMcOoblNNpN6qDRaQw=;
	b=EFSjVW0yw7E9F8YE4QFh6EHo7WdD5HsrZr4DB6rh/nVH+wbdAR5TgrpCAM8kLNo5NV+a
	 CcUvrhCz1ZlOL/oNP7zvs/pk9jy0L5QAu2EI9HK1qwZc2vuYbLjZbZ8TLLPO/z+0TjG+9
	 DaoNecho062dy2JGbgNkZpO8SmvNTjJaMaSMohw3LiJYZk0hm8p7LhJJjkiSNHDlddPjg
	 nmL+FSx6yk8Sk4jbz1hN/csLXW/AumU7OhrvGGwla69+pGqmK0D9gLzAMWTUed1GtgIx+
	 wKxMRvRrZEW51rEGyql2LQGgKQxy9lh6vRRfcBsGYKivj2uQQd9DsFqw1epslJ5sjQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrKFL9oT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1768A606A31D
	for <linux-usb@vger.kernel.org>; Sun, 13 Dec 2026 17:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrKFL9oT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62B71F00936;
	Sun, 13 Dec 2026 17:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181625;
	bh=i0WW9vqHtUXxmrONFOJJ04+YSAMcOoblNNpN6qDRaQw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RrKFL9oT1oupasFnVbED1LwKJ3uFI1j70BC+5lyCML7F6MOWZajR1vb88VLhHmB3C
	 DCYsZ1ykz5UtCbg6x1qWwRvflKWz07DCx0uMAS9Wv+5e43sVkrF9nEA/8a63uRw1DT
	 iCOPwLzThIwR9RUvZVpm9rNu94itiZUtFXulyWdqZAYPTDLTWN6p6V4Q3Y+BHbSyZP
	 D6Ta5936NALiQU5dpLqxwwWX/e5UTlKaLftZLRMSwZDA2lJbEHaSKL6EOaJZiYl4Cm
	 PPrEza2B7EbkQOISdRGLQbHfBqEFJshm5TChYBtDZL/vWmC8+X5ZeWIESstVnL2hEV
	 6wEH+SCfF8GkQ==
Message-ID: <sashiko-outbox-267035@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/5] usb: mtu3, phy: xsphy: Add MT6983
Reply-To: sashiko-reviews@lists.linux.dev
To: "Venkat Yadlapati" <venkat.yadlapati@yahoo.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
References: <20261213-aries-usb-v2-0-0ed499698d2f@yahoo.com>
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
Date: Sun, 13 Dec 2026 17:07:05 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("dt-bindings: phy: mediatek,xsphy: Add mediatek,force..."): 1
  potential issue (1 Low)
- Patch 4 ("phy: mediatek: xsphy: Force the session on ports wit..."): 1
  potential issue (1 Medium)
- Patch 5 ("usb: mtu3: Set the USB2 PHY mode with the role on MT..."): 3
  potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 3-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213-aries-usb-=
v2-0-0ed499698d2f@yahoo.com
