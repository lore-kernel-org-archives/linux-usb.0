Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987286;
	b=pwRnzRjKyAnl79ujiDwc3e61ydULRZLX2MQ0DJu1jgojCvGHa54tgqZARtthXO4t5bxQ
	 CbTSRLjgEAJXVtUNGa5g2RANlR58VNuefDoAcDOzrbpgMtC3dfby+m3Cl7BleJOAR775P
	 McsYqHcEAOyOy+lEpnaCirIYB0HRaaljt3yN6Um/RCE4QL71eLRpjDXxC8deNMBsPhF5u
	 lbfWdNrQBMNUFHiYIySe7iGF0JkkNlN0oGA0XlBA5vTwsSVBf3qNnxUIWQF/T5HdEfUhj
	 Qj/iswDoplGpsWdLIlUerSYnyJ4YtEHYsu1cGLWSjEb9QR+y18zQ2XXUHcbAGGWbC8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987286;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6AAPtr9lC7kz9UGXvdxJQhBixZLYZ8ifsJARykjS+e8=;
	b=t899Ru9F/029xZvcZPRPDDcUI/Vtd9QQctXgU1O0EH71Kd7iRV5bcPAu4/O9S6SwDmDO
	 YkrcQ4XOzXGOQhii/LREP4kFz+SacTh1Ml1Gw7FG0SkC9N9ohpcgXg5+mM/iBvvHaFNQQ
	 e4jWA66+fbUXnqrilHrWvI4FIfFHzjcQlySZgY2k7euk+IDf7Mmj/HSICDsQ6F/33H2V0
	 spQDkRJJV9141+DA9o6Ct2WfBiG0phOG4kKKRL1RFARSTIRffuQiWhg33SWUUhxPyf5sv
	 mD28w1diuc22yjM3JAg9zVdXQ6GYLWjcB6IZIceMEuCI+DmLGMW99TyZhJu23paXmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF5GdP+a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D7F606A325
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 11:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF5GdP+a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2031F0092B;
	Fri, 11 Dec 2026 11:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796987285;
	bh=6AAPtr9lC7kz9UGXvdxJQhBixZLYZ8ifsJARykjS+e8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dF5GdP+a0Ie91SgnYCmwDVCqRLXblpFlhKvTB5fM9CX5okTC2poSZzsQ/fMxj4jLq
	 9Ukq7As/HvOqlzloymXzeMMYXn8yolJiYCi1xqRnJjcwpGjfj6938vMlizibIDZME2
	 +ArkPbrBZHwe1KuW4hNgJyyS8xPRLN309zvxF42CdYWCCn3Ojt/xiqHYdJHpotd0W1
	 XodDaHO4vgYAE3qpCLuc7SDeapiISzAcjqQcWsPpHvBtTUmYbQw1Y7nxmAMuK6o7dh
	 +6kNHxxmLd8g8ZVIupJInqCJhQ9q15ifgiSq7TNMfGPkl/zxjvFyeP+OdbZWoBFub9
	 0KIaTd7yxe90Q==
Message-ID: <sashiko-outbox-263224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] xhci: increase xhci_handshake() poll interval to
 reduce timeout overrun
Reply-To: sashiko-reviews@lists.linux.dev
To: "Henry Tseng" <henrytseng@qnap.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211102753.21473-3-henrytseng@qnap.com>
References: <20261211102753.21473-1-henrytseng@qnap.com>
 <20261211102753.21473-3-henrytseng@qnap.com>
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
Date: Fri, 11 Dec 2026 11:08:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] xhci: missing Fixes trailer for xhci_handshake() timeout overrun
  fix
--

commit 5824a049c98164ae386aac7110bf9e992f4bce2c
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
Since this fixes the timeout overrun regression introduced when
read_poll_timeout_atomic() stopped using ktime_get(), should this
include:

  Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout=
_atomic()")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211102753.2147=
3-1-henrytseng@qnap.com?part=3D2
