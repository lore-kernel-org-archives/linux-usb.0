Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618989;
	b=0zL3qc5RfH2b1r3Jr5OKPo4A4Loo4ozTGgZCsMnMkql9lCdP+ttl+6WKwwCyzooiIk/A
	 dcRBAqpP/1tFFxlBdK+UbKSIeK4GSeXXhxiwOyK6qPX6Yl/eg0AvrkbAwWA3cmNMCQTHU
	 jEiuN+A3YUO8E4zOL9G4+KJ3c+kxCdcvuanGNxnNt+F1hhY13VjvQVrugdazA0vXczzsn
	 cFfU/5O1PtjntvaPSUEVcjmwVJYuQLskeH4y6YROTNWimg3JhjV2YDxCkj8rD7LxG3vYZ
	 WNVmVOEccOKrEZpyWwjlEJ2o/FVGBelVOvrGJ+ma4fAtMrZ8p2J/VkOYLs76aJEqjQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618989;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LNq6zLONHTT6c6res22b8r6fzkemaBeCQs7+10VSffU=;
	b=k4IpH3NbA4FWnIBv5sQ768yOfOv3QvrGOrexureWBMts8QuhqQ6o07/1O7nAqWU/XeRa
	 O8OCE61XV9cvwLkydHnviBdcEHw7i/yonMABB6Ofz9RS+YbIaQnpM/6yi5Qyl+5srwGKb
	 qQwE1XyVBoRa0w0qAcyFsmzkabM/IYeCYI7zgymH4scAjIsMxHnfQa3kSf6zaXphBwFht
	 qo4ZQWsNkTJjvc8a3woDJbgQjWGwfeuUKdoAZfubrNC6c6HDGAZT0Xd7sW9H/lbWR6huC
	 JXqD/cA54JlAMmviSqW/m8GhI/fnQBKSZUjLp2hpQv/CdCqxgmcvS/OMu2ySfEV9X4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goJnjfov;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00282606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:36:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goJnjfov
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63F501F000D9;
	Fri, 18 Dec 2026 18:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797618988;
	bh=LNq6zLONHTT6c6res22b8r6fzkemaBeCQs7+10VSffU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=goJnjfovfCirpca/eI2h/RnzAGrWM/GtckgeZpkzmNzOfhcSVnf/miLPLG+QpxKFp
	 2uAnwqqPsdRQPHno/LWfaawF21CKFX4+xAZ8oumDR8o3GVd/b9L2dA4uUbmAyIq2XV
	 oibdikP5o19TPJ04MobF427By+Z0ChZWZYakIrK7Y8kPVfkd6+0yg0O1envJoxb2W/
	 C5fc00OotM4I5sQ/GTq4PEI1F5w8HxsKRExBQZ4yyg8aEJiRFzPtjPx4iEhTKYhuOH
	 QgUVVaehGfsISEEUuHrlPNBZ5E+OpRqJf0cCF9DX/GAtqFJJ3aCnfP02oMBYMKR6FD
	 tJjdWFFoH/wfg==
Message-ID: <sashiko-outbox-278398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: chipidea: host: Bounce pre-mapped URBs properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261219-chipidea-premapped-urb-v2-1-c7b1aff636d2@gmail.com>
References: <20261219-chipidea-premapped-urb-v2-1-c7b1aff636d2@gmail.com>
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
Date: Fri, 18 Dec 2026 18:36:28 +0000

> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>=20
> With URB_NO_TRANSFER_DMA_MAP the controller uses urb->transfer_dma, so
> replacing urb->transfer_buffer with a bounce buffer changes nothing: the
> transfer still goes to the original buffer, and for IN the untouched
> bounce buffer is then copied over the received data.
>=20
> This breaks the SHIELD Portable (Tegra114) gamepad: its 14-byte HID
> reports never change.
>=20
> Check the alignment of transfer_dma for these URBs and drop the flag
> while the bounce buffer is in place, so the core maps it. transfer_dma
> and the flag are restored afterwards. Pre-mapped URBs without a CPU
> address or with an sg table are left alone.
>=20
> Fixes: fc53d5279094 ("usb: chipidea: tegra: Support host mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219-chipidea-p=
remapped-urb-v2-1-c7b1aff636d2@gmail.com?part=3D1
