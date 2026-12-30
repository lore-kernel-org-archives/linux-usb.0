Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667213;
	b=aP4/my9m3nv0m6IBWGrFzfNvOWqepIKB1OxcHtk4s1oxOBKHsljx2lqwsOdNZY0m5kW+
	 +0FJpwEZq31RWSVvQ/TwHb1haM2wAWqROWxSqnOi4W6vjJhT5QJxkiVlELaKEywIwRsCC
	 wOO+euHU/76Ir3otOiAqNuPdvPJqL01bbOyt4q67gP4bo28gKc9MWjVO9CqWQS8bOW6bo
	 2xHPgSugpmu6mQ9o3g+P0MBf5yad6yyWjzmcvmO5ol05WANJ52dfXA3ei5ivp3CwZ8JJC
	 CdTOfTen0JVMdPGEwfdgIvAs97uXtU0a0khK9ulOxjgjhHk5KKUcm4REXKuGWEJ4nDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667213;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Alno/tw7u/5yWbxaYfGKhfmu3fHlOakfKWNB+P4Er28=;
	b=PJP8lB6vqlI2KB6dPB7BkzTdoYAgJaR2oE5gmjE3x8saj71zOU/MyKaBjYb5F5gESGgi
	 NFdB/sJazBtBS8uYA90Or0Y+9p8OLWMqCx7tYfGPUlJ1td4f8gAVZnq4YvCverqjrBcVT
	 bYdYJVwbo2RpWuLG4rDvmekJmYv6+/CG547eCMphZA87HRGLgTjr+N/HEJqiLynSwKezG
	 7qt9OZwJDB8en4SgE4Hij7XLwgigjMUwvcRArRcmxeOun4Z4tyvttdTpeHPYjGdUGYN/n
	 Dhjlb2jVtKmvZR9e3Vgybptej7MXAiY/vSwfVYgQ1Z8Vy+kcdvzzWcnh/3x+dX4NSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j18PMsU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D533E606A31F
	for <linux-usb@vger.kernel.org>; Wed, 30 Dec 2026 21:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j18PMsU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521F91F000DA;
	Wed, 30 Dec 2026 21:46:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798667213;
	bh=Alno/tw7u/5yWbxaYfGKhfmu3fHlOakfKWNB+P4Er28=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=j18PMsU+z2PyJpHZfyNu/h56wnflXBU0FbGuAxv7HDKcfElhbwLla+kvbD8Dbaym6
	 bWR2uka5pab3h5ryoMxSiWLArlV0Elq7i/NuEV+XgiiVu2yJjg/HXI0dDYOnfG7r4Q
	 whY93uHmwMhqBfsAGgMDXKANFqGsM4UVwlS3sFoL/9hzIDgQgrQ2jJfSB/uS0fteee
	 K3dyeSwbuhs+ZExlLgyqbC9HfGHnntJaJvwIM/R3ESneRgoVGcq0HtVj/uF+NKA4I7
	 YJF1P9nrJdmcaOFebJvnQ9XQLMC5FS4nRCR1Y232skwcI0MAVsX/vr8hxqXBDX+tBL
	 sX/crsX9B/wzg==
Message-ID: <sashiko-outbox-293342@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: gadget: uvc: validate dwFrameInterval count
 against bLength
Reply-To: sashiko-reviews@lists.linux.dev
To: "Felix Huang" <akafelixab@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261230-uvc-dwframeinterval-count-check-v2-1-7cd40ab303fd@gmail.com>
References: <20261230-uvc-dwframeinterval-count-check-v2-1-7cd40ab303fd@gmail.com>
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
Date: Wed, 30 Dec 2026 21:46:52 +0000

> A frame descriptor is 26 + 4 * n bytes, so passing 58 or more entries
> to uvcg_frame_dw_frame_interval_store() wraps bLength (1 byte) when
> __uvcg_fill_strm() fills the descriptor and breaks host parsing.
>=20
> Check the descriptor size against bLength before allocating, using
> UVC_DT_FRAME_*_SIZE() like uvcg_extension_check_size(). Rejected
> writes leave the previous value intact.
>=20
> Tested on QEMU with dummy_hcd: 57 intervals succeed; 58 used to pass
> and now fail with -EINVAL, keeping the old 57.
>=20
> Fixes: 46919a23ee87 ("usb: gadget: uvc: configfs support in uvc function")
>=20
> Signed-off-by: Felix Huang <akafelixab@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-uvc-dwfram=
einterval-count-check-v2-1-7cd40ab303fd@gmail.com?part=3D1
