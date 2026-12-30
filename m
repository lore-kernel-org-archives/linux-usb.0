Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648046;
	b=gNCtsk7slTmY4ccTnczEENgPZ0kmH8Fb+fKdcDT7vKnhGvOtba/SC6pp/Rv+pd+CHbLO
	 /fcd16lCI5M9qxfksdrthJab4+df+j4AoDseiuXOyOIU5RnB3Mk2q9KcOak4k89Th3USH
	 at9Z+xJ1dJfT13Sdq2S35L8FyR0M+lzIeL9LHTh0xpCrN4ik7/UrrUsdtE9BAdRF2kyUc
	 pkJ9ZhjGdP7wP/2yLVnCBRmKR0iahwimyU41JkX59/Nw59yIPVzWYPHpoSNToVhajwzv8
	 7LUB/E6ARYo9066H7cf3bNceze2Q+bK5XM/wfZ8p4U81tNDlb0WrKCFLO7Z1r895k4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648046;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9+vOajJ6gJF6S+rdZC3rGANO459Aoxwmz4W/LM3nx90=;
	b=IN5WdObfOGkvpvKEM1agmZzEqG5Rmg/kIPIf1+lIVrUxVGDU8OhzDSvGwdioJYhGJTfQ
	 ImCeGkkmWwujP2zM4vJFwEHN5vv1CbPYy6lyFsI8QD/iG51YXle40vcG/3PRCdgVWKbx5
	 IILaVv/KLKz+OaVizsv7wghZRvgECOVA/KuoNMMkpDSJ1MQXK8FEzybFNfYosPsi2H2Xd
	 i2YtM+I+NvE0MBfPi8tIleg5Yeo+iJciefUjezw321si1wEcFWbqgdc+7EjTt2mnccehp
	 UJtqNLhbCoX+G1v0YBey/e3k+7d2J3UxMA3G9CK5OL4TRZW1YEJ0IyO/B+0geoCXpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kH8W/xbe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C11606A68B
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 16:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kH8W/xbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B7471F000D9;
	Wed, 30 Dec 2026 16:27:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648046;
	bh=9+vOajJ6gJF6S+rdZC3rGANO459Aoxwmz4W/LM3nx90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kH8W/xbenRt7vKgappu5ud5gG9msbeOmNhxKNEWVK+Wb4cdUX1uByIbR8BlenBfNe
	 piUhU4Bg9dmAghCcX95e3f+WLQ2dHJq3HlzvAsEwWgfEU56yMJKedG9BkIjaBwwv+Z
	 BVbVlMrvDEynM/VTp3Mziur5IZSzK2CqbZXu9IpJMwm6r/K6t99DoujJmznFuvfxnQ
	 LpLjS0ntzdf+YI5FHCwuszxrth11Fxc0eGu7N0rIYgyuZ1brk4vx6oyOeF0pvW0ngC
	 RiLceAN+je+DqDXtD2acbQ6as/Uf9vPZfptsEGtqyGp3VDyojnjx3kZ3hTomHrLkPP
	 M2/+XcfmFGsCg==
Message-ID: <sashiko-outbox-293067@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] usb: gadget: uvc: fix a deadlock and two races of
 the workers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230161227.2525169-1-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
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
Date: Wed, 30 Dec 2026 16:27:25 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("usb: dwc3: gadget: fix the return value when an isoc..."): 1
  potential issue (1 Medium)
- Patch 4 ("usb: gadget: uvc: drop req_lock around usb_ep_queue()"): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 3 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230161227.2525=
169-1-sashal@kernel.org
