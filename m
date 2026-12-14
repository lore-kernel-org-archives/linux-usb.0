Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259754;
	b=khvefbckP+XUg2DjxOruPG6buK8SkvNeMH/PzQFyLiVxbYHbZyNO7XGFt9vNjnOz56s6
	 +ayAJXQ0dDqUr3x1XfMa34Gbe734IZ7wWYoESOjA5gbInAwOEZuo6JqYd1TjXQN6SfYzO
	 EEkjWrUClo9OkWfBcMAkIaCmas2RMGNoK9fHpe+EbI2VYWE22WrZzZZQPEUPWtL9NDQYD
	 k3tbEz091WzbBsGBaUq+HN/IPJ4Hk+lIxyPaBjD0M/+pbBCbY7v7LsSBbErHfLngYPjnm
	 iDwBO+p18tuRErGu4nioXYUyZ7T8UTUUuGjD5h2YLYZRyVswp7YVg6hcPD32v+iQGRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IG1WNqT6jYWdIds7IMDc0lbO0Kv7kzSAS32IKbDdbMA=;
	b=mSNv6UHQeECazkOU8DtVkSP5xTIwDRN43qLbL7hr8iWKboZtuTDtytkrk/W00+yBK7GR
	 ay38tQX1kCAhoVKeIwAziKrrRBgj8kR46z+p8h5HYMOJZhA5t5S+HiCoIWQ8S479XgWtr
	 02SO+pDYBtqwYJcRVeAePxpT0/TQbFL6rgL+TtKjWaVvyNjK5OS1xmfLrH1o9M2c8MEz4
	 ZO/QvAJfsOGP2ke1h2yLKpi7fKsZ4YrSDfsEt1yMps13hTqpNzUUNpHDft8sFMK3nLArE
	 cCVkjKuLKutwrYy6Oy1UE00oOulbONFqctulwq3kSlkBRtazzVuvE5YFfLujt7e0nWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCKSVYWg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3077606A32F
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:49:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCKSVYWg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8D11F01563;
	Mon, 14 Dec 2026 14:49:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259753;
	bh=IG1WNqT6jYWdIds7IMDc0lbO0Kv7kzSAS32IKbDdbMA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GCKSVYWgbyD2UFO7dimZtsbQSJiRzDIeWJRvgkJGCeOogjvslrYEKr3KyriKrQwvv
	 MpgW8IOmLpWfZlJx53c2wN9R8/2RakUDa22w40uXKY5PPgpo54CaYrBJrKLZPQwG8C
	 eERG+scCCkOBDryITsOTZ0at0yDxF3gjbphj7aPFpUF7SCkmUeITp5b2kUJKkoroP1
	 2xT3vz1orNUyVRbmPy3ezHigaewrOFepOofMQd5WXBXUEVGxkn3Qbr+0EjbXk47+FB
	 CiGqO0ic2fX/tG9H/cDg3MWuw556mc89B3MQOIIKKGLEwYgHXTir0XGNHToze8l2YX
	 TEOaNSGtuiMyg==
Message-ID: <sashiko-outbox-268769@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y 0/3] usb: usbip: ISO receive fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yongjin Lee" <contact@marulee.dev>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261214143232.521-1-contact@marulee.dev>
References: <20261214143232.521-1-contact@marulee.dev>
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
Date: Mon, 14 Dec 2026 14:49:13 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: usbip: fix integer overflow in usbip_recv_iso()"): 2
  potential issues (2 High)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214143232.521-=
1-contact@marulee.dev
