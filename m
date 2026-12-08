Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725898;
	b=FqhrSczL+bc28PWOWuSQJLlba2rEBdlIvZic5WH5TXO7GkAuZoiG6g1EtvFhoNzX8ytD
	 JYgZLQL3j4iozi6XzAIVLJ5NPZxKf5kw9c8eL0k2D1YA7cJSUCG7q8Yp1D4KRz9g35Mgu
	 N6JZEoLOMfrEY5e8KpKQTojHsn64oHQxQpl5V2t/rnQvavKnULPGu3r7taway7z3uHeTS
	 f5/+RJQeA/GKFFIpPgw2R5UjiEnqSGFcEzJ/6yGEawqz2zvQLpCBZAgeSetoU78WY+a4I
	 acifYaG7aIfprvPDjPihZuotNME45T6jzb6zNfg0agGc6W2ozTHlgPcuuYnwL85QeRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725898;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sQPznRPiiKfycplFexqHSiCqBBR6U9DKHCNCRbAYr1U=;
	b=v5g6WNoNGKC4ALo+bnljoTIA6xgCqeT/eqbh5zzMKhkTFIfGK+v6CIljbdbAl4pARqOa
	 5t6P6dDCL+Cs4akQ+n1wVVXjKHRVwo6YiACbauSsUBE9TVo0apHBaamQZrHuaLerVP6mh
	 hws4fppdQdHBX4fm0pN05kquFnivCjkbM37A9BYoh4wAvDyE1tb1Q7T5lCbBtb4oXQwOy
	 d8QQZmdiN6y6nrTEhwwhkX1OR4MQag1coJ/XpyCYh/9johumSp+L/utcJ9HmxEmyNPTJr
	 JORcSB/HUBFD07QgVRdW4GKm4qz9p+nDtxoslpvxg+DbjwK++LWYJCoJQPjdcRL1Ltg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaC8ecXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E7BD606A32D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 10:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aaC8ecXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5BA11F0092B;
	Tue,  8 Dec 2026 10:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725897;
	bh=sQPznRPiiKfycplFexqHSiCqBBR6U9DKHCNCRbAYr1U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aaC8ecXMUAZWMe5DVCI+3r89d8K8oKd1ou2ppQQWZw5Pbw0mo/Tn+IrzoQs3CbLX/
	 4kLN5Km+VIfm6dIuRqxCeD1jhqx04RJ/dsssLIr/MlVGXOqw6p4OiHn7Il/m2XAh1p
	 INc7NLus8u8UJ1Xyx8TuiYq2GQEUs0uKTA5HVnEVi2yU0v1XPI4pvMArN0U2m7zfib
	 eTcP0RhtkZCCDp3sUenSYnP1JJrHLm39K/hawd9yjo3hjTrOLweEGNLiIzO/ZpwujB
	 Dqzf5HE6lr8z6mU4KtK9oAX5i/RJxFhybtssBf7dw9tDhwz8JmHyJiCFjAV9MKq1fA
	 a4JQLa/3F0VQg==
Message-ID: <sashiko-outbox-256199@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] xhci: increase xhci_handshake() poll interval to
 reduce timeout overrun
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Tseng" <henrytseng@qnap.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208102213.14704-3-henrytseng@qnap.com>
References: <20261208102213.14704-1-henrytseng@qnap.com>
 <20261208102213.14704-3-henrytseng@qnap.com>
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
Date: Tue, 08 Dec 2026 10:31:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xhci: missing Fixes trailer for xhci_handshake() timeout overrun
--

commit bb9cb918b6e706f28777a2b1d30dd0e0631a5c4e
Author: Henry Tseng <henrytseng@qnap.com>

> xhci: increase xhci_handshake() poll interval to reduce timeout overrun
>
> xhci_handshake() polls the register with readl_poll_timeout_atomic()
> and a 1 us delay. Commit f7fac17ca925 ("xhci: Convert xhci_handshake()
> to use readl_poll_timeout_atomic()") moved it to this helper, which at
> the time computed its deadline with ktime_get(). Commit 7349a69cf312
> ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") then
> replaced that deadline with one counted from the delays, which does not
> include the time spent in readl().
>
> On an AMD Raven USB 3.1 xHCI (1022:15e0), the 5 s command ring abort
> handshake in xhci_abort_cmd_ring() returned -ETIMEDOUT 15.41 s later:
>
>   [  194.053352] xhci_hcd 0000:0c:00.3: Abort command ring
>   [  209.463335] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring=
: -110
>
> Increase the delay to 10 us, so that it is larger than the time the
> read takes. With this change the same handshake returned -ETIMEDOUT
> 6.05 s later:
>
>   [  228.874047] xhci_hcd 0000:0c:00.3: Abort command ring
>   [  234.925506] xhci_hcd 0000:0c:00.3: Abort failed to stop command ring=
: -110
>
> Suggested-by: Michal Pecio <michal.pecio@gmail.com>
> Signed-off-by: Henry Tseng <henrytseng@qnap.com>

[Severity: Low]
This fixes a timeout overrun regression in xhci_handshake() introduced
when read_poll_timeout_atomic() stopped using ktime_get().  Should this
include a Fixes tag so stable backports pick it up?

  Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout=
_atomic()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208102213.1470=
4-1-henrytseng@qnap.com?part=3D2
